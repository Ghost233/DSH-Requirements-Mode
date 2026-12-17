#!/bin/bash
# 把需求定义插件打包成干净的 Antigravity 插件并安装。
# 只复制插件必需文件，不带入 .git、.agents、.ghswitch 或 DSH 配置。
# 用法：scripts/install-antigravity.sh [--check-only]
set -euo pipefail

check_only=0
case "${1:-}" in
  "") ;;
  --check-only) check_only=1 ;;
  *) echo "用法: $0 [--check-only]" >&2; exit 2 ;;
esac

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

for file in plugin.json icon.svg LICENSE.upstream README.md; do
  cp "$REPO_ROOT/$file" "$STAGE/$file"
done
mkdir "$STAGE/skills"
for skill in "$REPO_ROOT"/skills/*/; do
  [ -f "$skill/SKILL.md" ] || continue
  cp -R "${skill%/}" "$STAGE/skills/"
done
find "$STAGE" -name .DS_Store -delete

agy plugin validate "$STAGE"
if [ "$check_only" -eq 1 ]; then
  echo "校验通过（--check-only，未安装）"
  exit 0
fi
agy plugin install "$STAGE"
