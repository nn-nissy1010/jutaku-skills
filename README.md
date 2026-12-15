# jutaku-skills — ひとり受託の Claude Code スキル（無料版3本）

業務の自動化やアプリづくりを**ひとりで受けている人**のための、Claude Code のスキル3本です。

| スキル | すること |
|---|---|
| hearing-to-spec | 打ち合わせのメモ → 要件の一枚紙（目的・使う人・できるようになること・やらないこと・成功の基準）と、お客さんへの質問3つ |
| weekly-report | 作業の記録 → 非エンジニアのお客さん向けの週の報告（専門用語なし・「できたこと／来週／お願い／ずれ」） |
| pre-delivery-check | 納品前の点検。合鍵（APIキー・Webhook）の直書き・個人情報らしきもの・渡してはいけないファイル・git の履歴を探す道具（scan.sh）つき。見つけた値は画面に出しません |

## 入れ方（Claude Code の中で2行）
```
/plugin marketplace add nn-nissy1010/jutaku-skills
/plugin install jutaku-free@jutaku-skills
```
入力欄に `/` と打ち、`hearing-to-spec` などが出れば入っています。

<details><summary>コピーで入れる場合</summary>

**Mac**:
```bash
git clone https://github.com/nn-nissy1010/jutaku-skills && mkdir -p ~/.claude/skills && cp -R jutaku-skills/skills/* ~/.claude/skills/
```
**Windows（PowerShell）**:
```powershell
git clone https://github.com/nn-nissy1010/jutaku-skills; New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills"; Copy-Item -Recurse "jutaku-skills\skills\*" "$env:USERPROFILE\.claude\skills\"
```
</details>

## 使い方
- 「打ち合わせのメモを一枚紙にして」→ `jutaku/01_spec.md` ができます
- 「今週の報告を作って」→ `jutaku/worklog.md`（毎日1行の作業の記録）から `jutaku/reports/〈日付〉.md` ができます
- 「app フォルダを納品前チェックして」→ `jutaku/07_check.md` ができます

名前で呼ぶこともできます（例: `/weekly-report`）。
出てきたものは必ずご自分で確かめてください。お客さんへのメールを勝手に送ることはありません。

## 使ってよい範囲
LICENSE.txt をご覧ください。
