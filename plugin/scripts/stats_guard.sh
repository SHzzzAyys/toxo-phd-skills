#!/usr/bin/env bash
# stats_guard.sh — 编辑含统计数值的文件后提醒核查
# 触发：PostToolUse (Edit|Write)
# permissionDecision: allow（提醒，不阻断）

set -euo pipefail

# 读取工具输入
INPUT=$(cat)

# 获取编辑内容
CONTENT=$(echo "$INPUT" | jq -r '.tool_input.new_string // .tool_input.content // ""' 2>/dev/null || echo "")

# 检查是否包含统计相关模式
if echo "$CONTENT" | grep -qiE 'P\s*[<=]\s*0\.[0-9]|P\s*<\s*0\.0[0-9]|n\s*=\s*[0-9]|mean\s*±|±\s*SD|±\s*SEM|ANOVA|t-test|F\s*\(|η²|fold change|Ct\s*值|Ct\s*='; then
  echo '{"permissionDecision":"allow","message":"⚠️ [stats_guard] 检测到统计数值或检验结果。请核查：\n1. P 值与显著性标注匹配（*/<0.05, **/<0.01, ***/<0.001）\n2. 数据表达方式全文统一（mean ± SD 或 mean ± SEM）\n3. 数值可追溯到原始数据（图表/Prism/qPCR）\n4. 统计方法正确（ANOVA/t-test 选择依据）\n使用「核查结果」或 /stats-audit 触发详细核查。"}'
else
  echo '{"permissionDecision":"allow"}'
fi
