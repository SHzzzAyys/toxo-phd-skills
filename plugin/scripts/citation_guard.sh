#!/usr/bin/env bash
# citation_guard.sh — 编辑引用相关内容时提醒核查
# 触发：PreToolUse (Edit|Write)
# permissionDecision: allow（提醒，不阻断）

set -euo pipefail

# 读取工具输入
INPUT=$(cat)

# 获取目标文件路径
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.command // ""' 2>/dev/null || echo "")

# 检查是否是论文相关文件
case "$FILE_PATH" in
  *.md|*.tex|*.txt|*.docx|*.rst)
    ;;
  *)
    echo '{"permissionDecision":"allow"}'
    exit 0
    ;;
esac

# 检查内容是否包含引用相关模式
CONTENT=$(echo "$INPUT" | jq -r '.tool_input.new_string // .tool_input.content // ""' 2>/dev/null || echo "")

if echo "$CONTENT" | grep -qiE '\[[0-9]+\]|\[[0-9]+-[0-9]+\]|PMID|DOI|et al\.|参考文献|引文|引用|文献'; then
  echo '{"permissionDecision":"allow","message":"⚠️ [citation_guard] 检测到引用相关内容。请确认：\n1. 引文编号与参考文献列表对应\n2. 引用声明可在原文中定位\n3. 参考文献格式符合 GB/T 7714-2015\n使用「核查引用」触发详细检查。"}'
else
  echo '{"permissionDecision":"allow"}'
fi
