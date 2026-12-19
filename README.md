# Codex Session Triage

**Codexの会話をいくつ並行しても、次に開くのは 🔴 判断待ち と 📤 送信待ち。**

サイドバーの会話名に「状態・分類・件名」を付ける非公式スキルです。最初は変更候補だけを表示します。

[使ってみる](#使ってみる)　·　[15分ごとに整理する](#15分ごとに整理する)　·　[元に戻す](#元に戻す)　·　[Claude版](https://github.com/chaenmasahiro0425/claude-session-triage)

<p align="center">
  <img width="580" src="docs/sidebar.gif" alt="6件の会話を整理し、配色を選ぶ会話と案内を送る会話が見分けられるデモ">
</p>

<p align="center"><sub>架空の会話によるデモです。色と右側の説明は演出です。実際には会話名の先頭に印が付きます。</sub></p>

## 使ってみる

Codexデスクトップで会話の一覧・読み取り・改名が使える環境が対象です。Macでの導入例です。

**1．ターミナルでインストール**

```sh
git clone https://github.com/chaenmasahiro0425/codex-session-triage.git
cd codex-session-triage
sh install.sh
```

[インストーラー](install.sh) はスキルの3ファイルを `~/.agents/skills/codex-session-triage/` にコピーします。同名のフォルダがあれば停止します。定期実行は登録しません。

**2．Codexの新しいチャットで試す**

```text
$codex-session-triage 直近10件をプレビューして。
```

例として「この2案を比較して」が「🔴 【💻 開発】配色の比較」になり、次の一手に「青か緑を選ぶ」と表示されます。プレビュー中は元の会話名も配置も変わりません。

**3．気に入った候補だけ適用する**

```text
さっきの候補のうち配色の比較とイベント案内の2件だけ、表示名を変更して。移動はしないで。
```

| 印 | 状態 | 次にすること |
| :---: | --- | --- |
| 🔴 | 要確認 | 選択肢を決める、回答する、エラーを確認する |
| 📤 | 送信待ち | 保存済みの下書きを開いて自分で送る |
| 👀 | 確認中 | Codexがテストなどの結果を確認するのを待つ |
| ⏳ | 作業中 | Codexの作業を待つ |
| ✅ | 完了 | 残りの作業なし |

日程が未確定の案内メールは下書きがあっても 🔴 です。日程が決まり、保存も確認できて送るだけなら 📤 になります。

## 15分ごとに整理する

手動で試した後、専用のチャットで次のように依頼します。頻度や実行可否は環境によって異なります。定期実行もCodexの利用枠を消費します。

```text
このチャットで15分ごとに次の処理を実行するよう設定して。
$codex-session-triage 直近30件を確認。初回はプレビューのみ。
2回目以降は表示名の更新だけ許可します。移動は禁止。
手動の名前やピン留めは維持し、判断に迷う変更は見送ってください。
```

初回は直近のやり取りを確認し、適用後は前回から変化があった会話と保留分を中心に読みます。上限は直近100件です。停止する場合はアプリ側の該当する定期実行をオフにしてください。

### セクションにも振り分ける場合

```text
$codex-session-triage 未分類の会話から既存の「発信・連絡」に移せる候補を見せて。
```

候補を見てから「新機能の紹介文だけ『発信・連絡』へ移動して」と指定します。依頼の目的と成果物など複数の根拠がそろった場合だけが対象です。進行中、承認待ち、手動配置、所属が曖昧な会話は移しません。プロジェクトや作業ディレクトリは変えません。

## 元に戻す

```text
$codex-session-triage 直前の整理を元に戻す候補を見せて。
```

候補を確認したら戻したい会話を指定します。変更後に更新された会話や記録がない操作は自動で戻せません。

<details>
<summary>データの扱いと制限</summary>

- 対象はローカルの通常のCodex会話です。判定時に直近のやり取りがCodexのモデルに渡ります。機密を扱う会話はあらかじめ除外してください。
- 適用時に `~/.codex/codex-session-triage/` へ確認事項（latest.md）、差分判定用の状態（state.json）、変更履歴（changes.jsonl）を保存します。タイトルや会話IDを含むので共有しないでください。
- 送信、削除、アーカイブ、会話内の指示の実行はスキルの対象外です。AIの判定には誤りがあり得ます。重要な操作は元の会話で確認してください。
- 必要なアプリ管理ツールが見つからないときは取得できた情報からの提案に留まります。CLIだけの環境では動作を想定していません。
- [判定ルール](skills/codex-session-triage/SKILL.md) · [保存と復元](skills/codex-session-triage/references/history.md) · [スキルの公式ガイド](https://developers.openai.com/codex/skills/) · [定期実行の公式ガイド](https://developers.openai.com/codex/app/automations/)

</details>

## English

A community skill for Codex desktop. Preview recent chats, mark decisions and drafts that need your attention, and optionally sort chats into existing sidebar sections. Renaming and moving require separate permission. Try `$codex-session-triage Preview my last 10 chats in English.`

[MIT License](LICENSE) · [Claude Session Triage](https://github.com/chaenmasahiro0425/claude-session-triage)
