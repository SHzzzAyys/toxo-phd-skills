# 🦠 toxo-phd-skills

> 弓形虫（*Toxoplasma gondii*）博士论文科研完整性 Claude Code 插件

[![Version](https://img.shields.io/badge/version-1.1.0-blue.svg)](https://github.com/SHzzzAyys/toxo-phd-skills)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

## 简介

本插件为弓形虫方向的博士论文写作提供全方位的科研完整性辅助，涵盖数据核查、引用验证、图注审查、写作规范、盲审防御、投稿准备等环节。

**核心原则**：绝不编造数据，不确定时标注"待核查"，每个数值可追溯来源。

## 安装

```bash
claude plugin add --git https://github.com/SHzzzAyys/toxo-phd-skills.git --subdir plugin
```

## 功能概览

### 技能 (Skills) — 关键词自动触发

| 技能 | 触发关键词 | 功能 |
|------|-----------|------|
| **论文结果核查** | 核查结果、检查数字、数据一致性 | 全文数值交叉验证 |
| **参考文献核查** | 核查引用、PMID、DOI | PubMed/Crossref 原文定位 + GB/T 7714 格式检查 |
| **图注审查** | 检查图注、panel 标签、图表一致 | 9 维度图注完整性检查 |
| **论文写作** | 写论文、润色、改讨论 | 结果/讨论分工、反夸大、术语统一 |
| **盲审防御** | 盲审、审稿人、答辩 | Top 10 问题预测 + 回答策略 |
| **实验报告生成** | 生成结果、Prism 结果、数据转结果 | 从数据自动生成标准化结果段 |
| **投稿准备** | 投稿准备、提交检查、送审准备 | 格式合规、敏感信息扫描、Checklist |
| **LaTeX 检查** | 检查 LaTeX、交叉引用、bibtex | 交叉引用、BibTeX 格式、编译错误检测 |
| **研究空白分析** | 研究展望、未来方向、写局限性 | 基于文献的可行展望建议 |

### 命令 (Commands) — 斜杠触发

| 命令 | 功能 |
|------|------|
| `/deep-check` | 一键全面深度检查（四大维度统一报告） |
| `/xray` | 论文结构透视 |
| `/stats-audit` | 统计方法审计 |
| `/format-check` | 格式规范检查 |
| `/help` | 帮助信息 |

### 自主代理 (Agents)

| 代理 | 功能 |
|------|------|
| **data-consistency-checker** | 自主扫描全文数据一致性，交叉比对所有章节 |
| **pre-submission-audit** | 投稿前全面自动审查，输出提交就绪评分 |

### 自动守护 (Hooks)

| Hook | 触发时机 | 功能 |
|------|---------|------|
| citation_guard | 编辑引用内容时 | 提醒核查引文格式和来源 |
| claim_guard (Prompt) | 编辑论文时 | AI 语义检测过度声明（升级版） |
| stats_guard | 编辑完成后 | 统计一致性提醒 |
| figure_guard | 执行命令后 | 图注完整性提醒 |

## 适用范围

- **研究方向**：弓形虫虫株毒力比较（BJ15/BJ9/ME49/PRU）、猫疫苗评价（rTgCypD/rTgMIC3）、转录组/WGS 分析、qPCR 验证、动物感染实验
- **论文格式**：中文博士学位论文（GB/T 7714 引用格式）
- **写作工具**：Word / LaTeX 均支持

## v1.1.0 更新内容

- **新增** Prompt Hook：`claim_guard` 从纯关键词匹配升级为 AI 语义理解检测
- **新增** `/deep-check` 命令：一键执行四大维度全面检查
- **新增** 自主代理：`data-consistency-checker`、`pre-submission-audit`
- **新增** 技能：实验报告生成、投稿准备检查、LaTeX 编译检查、研究空白分析
- **改进** 关键词覆盖范围，提高触发准确性
- **改进** marketplace 元数据，增加发现性

## 项目结构

```
plugin/
├── agents/
│   ├── data-consistency-checker/AGENT.md
│   └── pre-submission-audit/AGENT.md
├── commands/
│   ├── deep-check.md
│   ├── format-check.md
│   ├── help.md
│   ├── stats-audit.md
│   └── xray.md
├── hooks/
│   └── hooks.json
├── scripts/
│   ├── citation_guard.sh
│   ├── claim_guard.sh      (保留为后备)
│   ├── figure_guard.sh
│   └── stats_guard.sh
└── skills/
    ├── citation-pubmed-check/SKILL.md
    ├── experiment-report/SKILL.md
    ├── figure-legend-audit/SKILL.md
    ├── latex-compile-check/SKILL.md
    ├── research-gap-analysis/SKILL.md
    ├── reviewer-defense/SKILL.md
    ├── submission-prep/SKILL.md
    ├── thesis-result-verification/SKILL.md
    └── thesis-writing/SKILL.md
```

## 参考资源

- [Claude Code Plugins Reference](https://code.claude.com/docs/en/plugins-reference) — 官方插件规范
- [fcakyon/phd-skills-plugin](https://www.claudepluginhub.com/plugins/fcakyon-phd-skills-plugin) — PhD 科研完整性插件参考
- [K-Dense-AI/claude-scientific-skills](https://github.com/K-Dense-AI/claude-scientific-skills) — 科研技能集合
- [Galaxy-Dawn/claude-scholar](https://github.com/Galaxy-Dawn/claude-scholar) — 学术研究全流程助手
- [Orchestra-Research/AI-Research-SKILLs](https://github.com/Orchestra-Research/AI-research-SKILLs) — AI 研究工程技能库（7k+ stars）
- [Anthropic Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices) — Claude Code 最佳实践

## License

MIT
