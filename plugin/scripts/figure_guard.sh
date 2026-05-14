#!/usr/bin/env bash
# figure_guard.sh — 生成/修改图片后提醒检查图注
# 触发：PostToolUse (Bash)
# permissionDecision: allow（提醒，不阻断）

set -euo pipefail

# 读取工具输入
INPUT=$(cat)

# 获取命令内容
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // ""' 2>/dev/null || echo "")
STDOUT=$(echo "$INPUT" | jq -r '.stdout // ""' 2>/dev/null || echo "")

# 检查命令或输出是否涉及图片文件
if echo "$COMMAND $STDOUT" | grep -qiE '\.(png|jpg|jpeg|svg|pdf|tif|tiff|bmp|eps)\b'; then
  echo '{"permissionDecision":"allow","message":"⚠️ [figure_guard] 检测到图片相关操作。请检查：\n1. Panel 标签 (A/B/C/D) 与图注一一对应\n2. 组名一致：BJ15/BJ9/ME49/PRU/PBS\n3. 统计标注 (ns/*/***) 与 P 值匹配\n4. 样本量 n 值已标注\n5. 显微图颜色标记已说明\n使用「检查图注」触发详细审查。"}'
else
  echo '{"permissionDecision":"allow"}'
fi
