# 弓形虫博士论文科研完整性规则

本项目是一个 Claude Code 插件，用于辅助弓形虫（*Toxoplasma gondii*）博士论文的科研完整性审查。

---

## 证据规则

1. **绝不编造数据**：不创造任何数值、P 值、样本量、实验结果。所有数字必须来自论文原文、图表、Prism 输出或原始数据文件。
2. **不确定时标注"待核查"**：无法确认的数值标注 `⚠️ 待核查`，而非猜测。
3. **溯源优先**：每个数值应可追溯到具体来源（图/表/Prism/.csv/qPCR Ct 值/RNA-seq DEG 列表/WGS SNP 表）。

## 写作规则

1. **结果段 vs 讨论段分工**：
   - 结果段：只写观察事实 + 必要统计（P 值、组间比较方向），不解释机制。
   - 讨论段：解释机制、与文献比较、阐述意义、承认局限。
2. **不夸大**：避免以下表述，除非有充分直接证据：
   - "首次发现/报道"
   - "填补了……空白"
   - "显著提高了防控水平"
   - "具有重大/深远意义"
   - "国际领先/国内首创"
3. **精确表述**：使用 "suggest" / "indicate" / "提示" / "表明" 而非 "prove" / "证明"（除非数学证明）。
4. **避免 AI 味模板句**：
   - ❌ "值得注意的是" "综上所述" "总而言之" "越来越多的研究表明"
   - ✅ 直接陈述事实或结论

## 引用规则

1. 每条引用声明必须可定位到原文具体位置（段落/图/表）。
2. 参考文献格式遵循 **GB/T 7714-2015**：
   - 期刊文章标识 `[J]`，网络期刊 `[J/OL]`，学位论文 `[D]`，专著 `[M]`
   - 作者姓名大写，名缩写，前 3 位作者 + ", et al."
   - 含 DOI 时必须列出
3. 引用核查优先级：PubMed → Crossref → Google Scholar → CNKI/万方 → ToxoDB

## 图表规则

1. 每个 panel (A/B/C/D…) 必须在图注中有对应描述。
2. 组名全文一致：BJ15、BJ9、ME49、PRU、PBS、rTgCypD、rTgMIC3。
3. 统计标注：ns (P≥0.05)、* (P<0.05)、** (P<0.01)、*** (P<0.001)。
4. 数据表达全文统一（mean ± SD 或 mean ± SEM，不混用）。
5. 统计方法在图注中注明（One-way ANOVA + Tukey, Student's t-test, etc.）。
6. 样本量 n 值必须标注。
7. 显微图标明颜色标记含义（DAPI/FITC/Cy3 等）。

## 术语表

| 统一写法 | 避免的写法 | 说明 |
|----------|-----------|------|
| *T. gondii* | *Toxoplasma gondii*（首次出现后） | 首次出现写全称+缩写 |
| BJ15 | BJ-15, Bj15 | Chinese 1 型代表株 |
| BJ9 | BJ-9, Bj9 | Chinese 1 型代表株 |
| ME49 | Me49, me49 | Type II 参考株 |
| PRU | Pru, pru | Type II 参考株 |
| tachyzoites | tachyzoite（复数场景） | 速殖子 |
| bradyzoites | bradyzoite（复数场景） | 缓殖子 |
| oocysts | oocyst（复数场景） | 卵囊 |
| tissue cysts | tissue cyst（复数场景） | 组织包囊 |
| rTgCypD | rTgcypD, rCypD | 重组蛋白疫苗 |
| rTgMIC3 | rTgmic3, rMIC3 | 重组蛋白疫苗 |
| qPCR | qpcr, QPCR, RT-qPCR（除非确实是RT-qPCR） | 实时荧光定量PCR |
| RNA-seq | RNAseq, RNA seq | 转录组测序 |
| WGS | wgs | 全基因组测序 |
| DEGs | DEG（复数场景） | 差异表达基因 |
| SNPs | SNP（复数场景） | 单核苷酸多态性 |
| One-way ANOVA | one way ANOVA, 1-way ANOVA | 单因素方差分析 |
| Two-way ANOVA | two way ANOVA, 2-way ANOVA | 双因素方差分析 |
| Tukey's HSD | Tukey, tukey | 多重比较方法 |
| GraphPad Prism | Prism, graphpad | 统计软件 |
| ToxoDB | toxodb, TOXODB | 弓形虫数据库 |
| KEGG | kegg | 通路数据库 |
| GO | go（基因本体时） | 基因本体 |
