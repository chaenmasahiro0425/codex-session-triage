#!/bin/sh
# Install only this skill, without enabling any background tasks.
set -eu
here=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)
source_dir=$here/skills/codex-session-triage
root=$HOME/.agents/skills
dest=$root/codex-session-triage
for file in SKILL.md references/history.md agents/openai.yaml; do
  test -f "$source_dir/$file" || { echo "Missing file: $file" >&2; exit 1; }
done
mkdir -p "$root"
if ! mkdir "$dest"; then
  echo "保存先を作れません。既存のスキルは上書きしません。" >&2
  exit 1
fi
mkdir "$dest/references" "$dest/agents"
for file in SKILL.md references/history.md agents/openai.yaml; do
  cp "$source_dir/$file" "$dest/$file"
done
echo "インストール完了。Codexで次の1行を試してください。"
echo '$codex-session-triage 直近10件をプレビューして。'
