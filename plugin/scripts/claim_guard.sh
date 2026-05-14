#!/usr/bin/env bash
# claim_guard.sh — 检测过强表述
# 触发：PreToolUse (Edit|Write)
# permissionDecision: allow（提醒，不阻断）

set -euo pipefail

# 读取工具输入
INPUT=$(cat)

# 获取编辑内容
CONTENT=$(echo "$INPUT" | jq -r '.tool_input.new_string // .tool_input.content // ""' 2>/dev/null || echo "")

# 检测过强表述模式
STRONG_CLAIMS=""

if echo "$CONTENT" | grep -q '首次'; then
  STRONG_CLAIMS="${STRONG_CLAIMS}\n  - \"首次\" → 建议改为「本研究发现」或「据现有文献，尚未见……的报道」"
fi

if echo "$CONTENT" | grep -q '填补.*空白'; then
  STRONG_CLAIMS="${STRONG_CLAIMS}\n  - \"填补空白\" → 建议改为「补充了……方面的数据」"
fi

if echo "$CONTENT" | grep -q '具有重大意义'; then
  STRONG_CLAIMS="${STRONG_CLAIMS}\n  - \"具有重大意义\" → 建议改为「为……提供了实验依据」"
fi

if echo "$CONTENT" | grep -q '显著提高'; then
  STRONG_CLAIMS="${STRONG_CLAIMS}\n  - \"显著提高\" → 建议改为具体描述提高的程度和证据"
fi

if echo "$CONTENT" | grep -q '国际领先\|国内首创'; then
  STRONG_CLAIMS="${STRONG_CLAIMS}\n  - \"国际领先/国内首创\" → 除非有客观评价依据，建议删除"
fi

if echo "$CONTENT" | grep -q '证明了'; then
  STRONG_CLAIMS="${STRONG_CLAIMS}\n  - \"证明了\" → 建议改为「结果表明」或「结果提示」"
fi

if echo "$CONTENT" | grep -q '毋庸置疑\|不言而喻'; then
  STRONG_CLAIMS="${STRONG_CLAIMS}\n  - \"毋庸置疑/不言而喻\" → 建议删除，直接陈述事实"
fi

if [ -n "$STRONG_CLAIMS" ]; then
  echo "{\"permissionDecision\":\"allow\",\"message\":\"⚠️ [claim_guard] 检测到可能的过强表述：${STRONG_CLAIMS}\n\n学术论文应使用谨慎表述，除非有充分直接证据支持。\"}"
else
  echo '{"permissionDecision":"allow"}'
fi
