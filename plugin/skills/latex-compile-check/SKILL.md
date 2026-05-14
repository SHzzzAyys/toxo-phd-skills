# LaTeX 编译与交叉引用检查 (LaTeX Compile Check)

## 触发条件

当用户消息包含以下关键词时自动激活：
"检查 LaTeX", "LaTeX 编译", "latex check", "交叉引用", "bibtex", "参考文献编译", "tex 检查", "编译错误"

## 功能描述

针对使用 LaTeX 撰写的弓形虫博士论文，检查编译相关问题：交叉引用完整性、BibTeX/BibLaTeX 条目格式、标签一致性、常见编译错误模式。

## 检查项目

### 1. 交叉引用完整性 (\ref / \label)

```
检查逻辑：
- 扫描所有 \label{xxx} 定义
- 扫描所有 \ref{xxx}, \eqref{xxx}, \autoref{xxx}, \cref{xxx} 引用
- 比对：是否有引用指向不存在的 label（→ ?? 标记）
- 比对：是否有 label 从未被引用（→ 冗余 label）
```

**常见问题模式**：
| 问题 | 示例 | 后果 |
|------|------|------|
| 引用未定义 label | `\ref{fig:survival}` 但无对应 `\label` | 输出 "??" |
| label 重复定义 | 两处 `\label{tab:1}` | 引用指向错误位置 |
| label 拼写不一致 | `\label{fig:BJ15_survival}` vs `\ref{fig:BJ15-survival}` | 输出 "??" |

### 2. 图表引用 (\includegraphics / figure / table)

- 检查所有 `\includegraphics{path}` 的路径是否指向存在的文件
- 检查图文件格式兼容性：
  - pdflatex: `.pdf`, `.png`, `.jpg`（不支持 `.eps`）
  - xelatex: 同上
  - latex+dvipdfmx: `.eps`, `.pdf`
- 检查 `\caption` 是否在 `\label` 之前（否则引用编号错误）
- 检查浮动体 `[htbp]` 设置

### 3. BibTeX/BibLaTeX 格式检查

对 `.bib` 文件逐条验证：

```bibtex
@article{Montoya2004,
  author  = {Montoya, J. G. and Liesenfeld, O.},
  title   = {Toxoplasmosis},
  journal = {The Lancet},
  year    = {2004},
  volume  = {363},
  pages   = {1965--1976},
  doi     = {10.1016/S0140-6736(04)16412-X}
}
```

**检查点**：
- [ ] 必要字段完整：author, title, journal/booktitle, year
- [ ] 作者格式：`{Last, First and Last, First}`
- [ ] 年份为4位数字
- [ ] DOI 格式：以 `10.` 开头
- [ ] 页码使用 `--`（非单横杠 `-`）
- [ ] 无重复 cite key
- [ ] 无 BibTeX 保留字符未转义：`&`, `%`, `#`, `_`（在 title 中）
- [ ] 期刊名拼写/缩写一致性

### 4. 与 GB/T 7714 的兼容性

如果使用 `gbt7714` 宏包或 `biblatex-gb7714-2015`：
- 检查 `\bibliographystyle{gbt7714-numerical}` 或 biblatex 配置
- 验证文献类型标识自动生成：`[J]`, `[M]`, `[D]`, `[C]`
- 检查中文文献的 `language` 字段是否设置

### 5. 中文 LaTeX 特殊检查

- **编译引擎**：确认使用 xelatex 或 lualatex（中文支持）
- **字体配置**：`\setCJKmainfont`、`\setCJKsansfont` 是否设置
- **编码**：文件是否为 UTF-8
- **ctex 宏包**：是否正确加载 `ctexbook`/`ctexart`
- **学位论文模板**：是否使用学校官方 cls 文件

### 6. 常见编译错误模式

| 错误 | 可能原因 | 建议 |
|------|---------|------|
| `! Undefined control sequence` | 宏包未加载或命令拼写错误 | 检查 `\usepackage` |
| `! Missing $ inserted` | 数学符号在文本模式中 | 用 `$...$` 包裹 |
| `! File not found` | 图片路径错误 | 检查 `\graphicspath` |
| `Citation undefined` | `.bib` 中缺少条目 | 核对 cite key |
| `Label multiply defined` | 重复 `\label` | 重命名 |
| `Float too large` | 图片超过页面 | 缩放或调整 |

## 输出格式

```markdown
# 🔧 LaTeX 检查报告

## 编译环境
- 引擎：xelatex / pdflatex
- 文献管理：bibtex / biblatex
- 模板：[学校模板名称]

## 交叉引用
| # | 类型 | 标签 | 问题 | 文件:行号 |
|---|------|------|------|-----------|
| 1 | \ref | fig:survival | 未定义 | main.tex:234 |

## BibTeX 条目
| # | Cite Key | 问题 | 建议 |
|---|----------|------|------|
| 1 | Zhou2018 | 缺少 DOI | 补充 doi 字段 |

## 图片文件
| # | 路径 | 状态 | 说明 |
|---|------|------|------|
| 1 | figures/fig3.eps | ⚠️ | pdflatex 不支持 eps |

## 建议操作
1. [按优先级列出修复步骤]
```

## 工作流程

1. 识别项目的 LaTeX 编译配置（引擎、文献管理方式）
2. 扫描 `.tex` 文件中的 `\label` 和 `\ref`
3. 解析 `.bib` 文件条目
4. 检查图片文件引用
5. 生成报告
6. 提供一键修复建议

## 注意事项

- 如果用户不使用 LaTeX（使用 Word），此 skill 不适用，建议使用 submission-prep
- 不执行实际编译（可能缺少 TeX 环境），仅做静态分析
- 针对不同学校模板可能有不同规范，首次使用时询问
- 与 citation-pubmed-check 技能联动：BibTeX 条目可交叉验证 PMID
