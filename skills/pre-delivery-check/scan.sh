#!/usr/bin/env bash
# 納品前の点検: 合鍵（APIキー・パスワード・Webhook）の直書き、個人情報らしきもの、
# 渡してはいけないファイルを探す。見つけた「値」は画面に出さず、場所と種類だけ出す。
#
# 使い方: bash scan.sh <点検するフォルダ>
# 終わりの番号: 0 = 何も見つからない / 1 = 見つかった（目で確かめる） / 2 = 使い方の誤り
#
# 注意: これは「見落としを減らす網」です。網にかからない書き方もあります。
#       最後は SKILL.md の目視の点検も必ず行ってください。

set -u

TARGET="${1:-}"
if [ -z "$TARGET" ] || [ ! -d "$TARGET" ]; then
  echo "使い方: bash scan.sh <点検するフォルダ>" >&2
  exit 2
fi

EXCLUDES="--exclude-dir=node_modules --exclude-dir=.git --exclude-dir=venv --exclude-dir=.venv --exclude-dir=dist --exclude-dir=build --exclude-dir=.next --exclude-dir=__pycache__ --exclude-dir=vendor --exclude=scan.sh"
FOUND=0

# $1 = 種類の名前, $2 = grep の追加の指定（-i など。無ければ空）, $3 = 探す形
check() {
  label="$1"; flags="$2"; pattern="$3"
  # shellcheck disable=SC2086
  hits=$(grep -rnIE $flags $EXCLUDES -e "$pattern" "$TARGET" 2>/dev/null | cut -d: -f1,2)
  if [ -n "$hits" ]; then
    FOUND=1
    echo "$hits" | while IFS= read -r h; do echo "  $h  [$label]"; done
  fi
}

echo "== 点検するフォルダ: $TARGET"
echo ""
echo "== 1. 合鍵の直書き（値は表示しません）"
check "Anthropic のAPIキー"        ""   'sk-ant-[A-Za-z0-9_-]{20,}'
check "OpenAI などのAPIキー"       ""   'sk-(proj-)?[A-Za-z0-9_-]{20,}'
check "AWS の合鍵"                 ""   'AKIA[0-9A-Z]{16}'
check "GitHub の合鍵"              ""   'gh[pousr]_[A-Za-z0-9]{30,}'
check "Slack の合鍵"               ""   'xox[abprs]-[A-Za-z0-9-]{10,}'
check "Slack の通知先URL"          ""   'hooks\.slack\.com/services/[A-Za-z0-9/]+'
check "Discord の通知先URL"        ""   'discord(app)?\.com/api/webhooks/[0-9]+'
check "Google のAPIキー"           ""   'AIza[0-9A-Za-z_-]{35}'
check "Stripe の本番の合鍵"        ""   '(sk|rk)_live_[0-9A-Za-z]{20,}'
check "秘密鍵のファイルの中身"     ""   '-----BEGIN [A-Z ]*PRIVATE KEY-----'
check "合鍵・パスワードらしき代入" "-i" '(api[_-]?key|apikey|secret|token|passw(or)?d|pwd|access[_-]?key|client[_-]?secret|webhook[_-]?url)["'"'"' ]*[:=] *["'"'"'][^"'"'"' ]{8,}["'"'"']'

echo ""
echo "== 2. 個人情報らしきもの（見本のアドレス example.com などは除く）"
# メールアドレス: 見本用のドメインを除いてから、場所だけ出す
mail_hits=$(grep -rnoIE $EXCLUDES -e '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "$TARGET" 2>/dev/null \
  | grep -vE '@(example\.(com|jp|org|net)|.*\.example|users\.noreply\.github\.com)' | cut -d: -f1,2 | sort -u)
if [ -n "$mail_hits" ]; then
  FOUND=1
  echo "$mail_hits" | while IFS= read -r h; do echo "  $h  [メールアドレス]"; done
fi
check "電話番号（ハイフンあり）"   ""   '(^|[^0-9])0[0-9]{1,4}-[0-9]{1,4}-[0-9]{3,4}([^0-9]|$)'
check "携帯の番号（ハイフンなし）" ""   '(^|[^0-9])0[789]0[0-9]{8}([^0-9]|$)'
check "郵便番号つきの住所"         ""   '〒 ?[0-9]{3}-?[0-9]{4}'
check "カード番号らしき数字"       ""   '(^|[^0-9])([0-9]{4}[- ]){3}[0-9]{4}([^0-9]|$)'

echo ""
echo "== 3. 渡す前に中身を確かめるファイル"
files=$(find "$TARGET" \( -name node_modules -o -name .git -o -name venv -o -name .venv \) -prune -o -type f \( \
  -name '.env' -o -name '.env.*' -o -name '*.pem' -o -name '*.key' -o -name '*.p12' -o -name 'id_rsa*' \
  -o -name 'credentials*.json' -o -name 'service-account*.json' -o -name '*.sqlite' -o -name '*.db' \
  -o -name '*.csv' -o -name '*.xlsx' -o -name '*.tsv' \) -print 2>/dev/null \
  | grep -vE '\.env\.(example|sample|template)$')
if [ -n "$files" ]; then
  FOUND=1
  echo "$files" | while IFS= read -r f; do echo "  $f  [合鍵か、本物のデータが入っているかもしれないファイル]"; done
fi

echo ""
echo "== 4. git の履歴（git で管理しているときだけ）"
if git -C "$TARGET" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  hist=$(git -C "$TARGET" log -p --all 2>/dev/null | grep -cE 'sk-ant-[A-Za-z0-9_-]{20,}|sk-(proj-)?[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{30,}|xox[abprs]-[A-Za-z0-9-]{10,}|hooks\.slack\.com/services/|discord(app)?\.com/api/webhooks/|AIza[0-9A-Za-z_-]{35}|-----BEGIN [A-Z ]*PRIVATE KEY-----')
  if [ "${hist:-0}" -gt 0 ]; then
    FOUND=1
    echo "  履歴の中に合鍵らしき行が ${hist} 行あります。今のファイルから消しても、履歴には残っています。"
    echo "  → その合鍵は作り直し（取り替え）が必要です。"
  else
    echo "  履歴に合鍵らしき行は見つかりませんでした。"
  fi
  tracked=$(git -C "$TARGET" ls-files 2>/dev/null | grep -E '(^|/)\.env$')
  if [ -n "$tracked" ]; then
    FOUND=1
    echo "  .env が git に入っています: $tracked  → .gitignore に足し、git から外してください"
  fi
else
  echo "  git では管理されていません（この項目は飛ばしました）。"
fi

echo ""
if [ "$FOUND" -eq 0 ]; then
  echo "== 結果: 網にかかるものはありませんでした。目視の点検に進んでください。"
  exit 0
else
  echo "== 結果: 確かめるものがあります。上の場所を1つずつ開いて「本物／見本／問題なし」に分けてください。"
  exit 1
fi
