# jutaku-skills — ひとり受託の Claude Code スキル（無料版3本）

業務の自動化やアプリづくりを**ひとりで受けている人**のための、Claude Code のスキル3本です。
有料版「ひとり受託キット」（スキル10本＋CLAUDE.md テンプレート＋架空の案件の見本）から、よく使う3本を抜き出しました。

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

## 有料版（全部入り）にあるもの
3本で手応えがあれば、受託の残りの仕事もまとめてどうぞ。

| スキル | すること |
|---|---|
| estimate | 一枚紙 → 見積もりの案と「含まれないこと」「前提（崩れたら見積もり直し）」の一覧 |
| kickoff-checklist | 発注書の書き漏れ（賠償の上限・検収・途中解約）の点検と、角の立たない頼み方の文 |
| change-request | 「ついでにこれも」を見積もりの1行で範囲内か外かに仕分け、選べる案と返事の下書き |
| plain-explain | 技術の話 → 「画面で何が起きるか」の説明（言い換え表つき） |
| handover | 引き継ぎ書（止め方・困ったときの表・合鍵の置き場・毎月の費用） |
| voice-loop | お客さんの声 → 次の提案・事例の下書き |
| risk-register | ひとり受託のリスク台帳と、起きたときの手順 |

ほかに、案件フォルダ用の CLAUDE.md テンプレートと、**架空の工務店の案件で10本を最初から最後まで通した入出力の見本**（打ち合わせのメモ → 見積もり93,000円 → 変更の頼み2件 → 納品前点検 → 引き継ぎ書）が入っています。

最初の30人は ¥1,480（そのあと ¥2,480）。買い切りで、更新版も無料です。
→ https://nissy-works.booth.pm/items/9338569

## 使ってよい範囲
LICENSE.txt をご覧ください。
