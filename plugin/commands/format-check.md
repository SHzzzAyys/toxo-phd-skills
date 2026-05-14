# /format-check — 格式批量检查

检查博士论文的格式规范性，覆盖参考文献、图表编号、缩写、标点等。

## 检查项

### 1. 参考文献格式 (GB/T 7714-2015)

- **作者格式**：姓大写 + 名缩写，前 3 位作者 + ", et al."
  - ✓ `DUBEY J P, LINDSAY D S, SPEER C A, et al.`
  - ✗ `Dubey JP, Lindsay DS, Speer CA, et al.`
- **文献类型标识**：
  - [J] 期刊论文
  - [J/OL] 在线期刊
  - [D] 学位论文
  - [M] 专著
  - [C] 会议论文
  - [R] 报告
  - [EB/OL] 电子资源
- **DOI**：有 DOI 的文献必须列出
- **卷号/期号/页码**：格式为 `卷(期): 起始页-终止页`
- **年份**：是否完整、是否与正文引用匹配
- **期刊名**：全文统一用全称或标准缩写

### 2. 图表编号连续性

- Figure 1, 2, 3… 是否连续，不跳号
- Table 1, 2, 3… 是否连续，不跳号
- 各章独立编号时：Figure 3-1, 3-2… 是否连续
- 正文中引用的图表编号是否都存在对应图表
- 图表是否在首次引用位置附近出现

### 3. 缩写规范

- 首次出现时是否有全称 + 缩写：如 "弓形虫 (*Toxoplasma gondii*, *T. gondii*)"
- 常见需检查的缩写：
  - dpi (days post infection)
  - hpi (hours post infection)
  - MOI (multiplicity of infection)
  - PBS (phosphate-buffered saline)
  - ANOVA (analysis of variance)
  - DEGs (differentially expressed genes)
  - SNPs (single nucleotide polymorphisms)
  - KEGG (Kyoto Encyclopedia of Genes and Genomes)
  - GO (Gene Ontology)
  - FDR (false discovery rate)

### 4. 标点符号

- 中英文标点不混用：
  - 中文语境用中文标点：，。；：？！（）
  - 英文/数学公式中用英文标点
- 常见错误：
  - 中文句子中混入英文逗号 `,`
  - 括号中英文混用：（abc) vs (abc)
  - 引号：中文用 "" 或「」，英文用 ""

### 5. 数字与单位

- 数字与单位之间有空格：`5 mL`, `37 °C`, `2500 tachyzoites`
- 百分号前有/无空格按学校要求统一
- 数值范围：`5-10` 或 `5~10`（全文统一）
- 小数点统一用英文句点

### 6. 其他格式

- 物种名斜体：*Toxoplasma gondii*, *Mus musculus*
- 基因名斜体：*ROP18*, *GRA15*, *MIC3*
- 蛋白名正体：ROP18, GRA15, MIC3
- 统计符号斜体：*P*, *F*, *n*, *t*
- 中英文之间加空格（推荐）

## 输出格式

```
# 📝 格式检查报告

## 参考文献格式
| # | 引文编号 | 问题 | 当前格式 | 正确格式 |
|---|---------|------|---------|---------|
| 1 | [5] | 作者未大写 | Dubey JP | DUBEY J P |
| 2 | [12] | 缺少DOI | — | 需补充 |

## 图表编号
- ✓ Figure 编号连续 (1-15)
- ✗ Table 3 在正文中引用但未找到对应表格

## 缩写规范
- ✗ "dpi" 首次出现于第 12 页，未给出全称
- ✓ "qPCR" 首次出现时有全称

## 标点/格式
- ✗ 第 8 页第 3 段：中文句子中使用英文逗号
- ✗ 第 15 页："5mL" 数字与单位间缺少空格

## 汇总
- 参考文献问题: X 处
- 图表编号问题: X 处
- 缩写问题: X 处
- 标点格式问题: X 处
```

## 使用方法

```
/format-check
```

然后提供论文文本或指定检查范围。
