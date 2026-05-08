# 中国石油大学（北京）毕业设计（毕业论文）LaTeX 模板

本模板用于中国石油大学（北京）本科毕业设计（论文）排版，基于中国石油大学（北京）地球科学学院本科生Word论文模板进行设计。由于Latex和Word本身底层实现存在区别，已经最大程度复现了Word论文模板要求的格式细节。

**请各位学弟学妹在使用本 LaTeX 模板务必让导师联系本科生院：010-89733244（校本部），0990-6633037（克拉玛依校区）确认当年是否允许仅提交 PDF，若需要提交Word请不要使用 LaTeX 模板！**

主文件为 `Thesis.tex`，样式文件为 `Style/cupthesis.cls`。模板已包含封面、摘要、目录、正文、图表、公式、参考文献、附录和致谢等常用结构，可直接在本目录中编译生成 `Thesis.pdf`。

> 说明：本文档面向手动部署Latex论文编译环境的同学，也提供了一个供 AI 助手快速读取的折叠块。若只是写论文，通常只需要阅读“快速开始”“Overleaf 快速引入指南”和“常用修改位置”。

## 快速开始

1. 修改封面信息：打开 `Tex/Frontinfo.tex`。
2. 修改摘要：打开 `Tex/Frontmatter.tex`。
3. 修改正文：打开 `Tex/Chap_Intro.tex`、`Tex/Chap_Guide.tex`、`Tex/Chap_Printing.tex`、`Tex/Chap_Conclusion.tex`，或新增自己的章节文件。
4. 修改章节入口：打开 `Tex/Mainmatter.tex`。
5. 修改参考文献：打开 `Biblio/ref.bib`。
6. 使用 XeLaTeX + Biber 编译。

推荐本地编译命令：

```bash
xelatex -interaction=nonstopmode -halt-on-error Thesis.tex
biber Thesis
xelatex -interaction=nonstopmode -halt-on-error Thesis.tex
xelatex -interaction=nonstopmode -halt-on-error Thesis.tex
```

编译成功后会生成：

```text
Thesis.pdf
```

## Overleaf 快速引入指南

### 方法一：上传整个模板压缩包

1. 将整个 `CupThesisLatex` 文件夹压缩为 `.zip`。
2. 打开 Overleaf。
3. 点击 **New Project**。
4. 选择 **Upload Project**。
5. 上传压缩包。
6. 打开项目后，将主文件设置为：

```text
Thesis.tex
```

7. 在 Overleaf 左上角菜单中设置编译器：

```text
XeLaTeX
```

8. 参考文献后端使用 Biber。若 Overleaf 没有自动运行 Biber，可在菜单中确认项目使用的是较新的 TeX Live，并重新编译两到三次。

### 方法二：新建空项目后上传文件夹内容

1. 在 Overleaf 新建 Blank Project。
2. 上传本模板中的以下目录和文件：

```text
Thesis.tex
README.md
Style/
Tex/
Biblio/
Fonts/
Img/
```

3. 设置主文件为 `Thesis.tex`。
4. 设置编译器为 `XeLaTeX`。
5. 点击 Recompile。

### Overleaf 字体注意事项

模板打包了 `Fonts/` 字体目录，用于尽量保证 Overleaf 和本地编译效果一致。请不要删除 `Fonts/`。如果 Overleaf 提示字体缺失，优先确认 `Fonts/` 是否完整上传。

## 文件结构

```text
CupThesisLatex/
├── Thesis.tex              # 主文件
├── README.md               # 使用说明
├── Style/
│   └── cupthesis.cls       # 样式文件
├── Tex/
│   ├── Frontinfo.tex       # 封面信息
│   ├── Frontmatter.tex     # 中文摘要和英文摘要
│   ├── Mainmatter.tex      # 正文章节入口
│   ├── Chap_Intro.tex      # 第 1 章示例
│   ├── Chap_Guide.tex      # 第 2 章示例
│   ├── Chap_Printing.tex   # 第 3 章示例
│   ├── Chap_Conclusion.tex # 第 4 章示例
│   ├── References.tex      # 参考文献入口
│   ├── Appendix.tex        # 附录
│   └── Backmatter.tex      # 致谢
├── Biblio/
│   ├── ref.bib             # 参考文献数据库
│   └── gbt7714-numerical.bst
├── Fonts/                  # 字体文件，Overleaf 不要删除
└── Img/                    # 封面 logo 和示例图片
```

## 常用修改位置

### 封面信息

打开：

```text
Tex/Frontinfo.tex
```

示例：

```tex
\thesissetup{
  code     = {11414},
  stunum   = {2013141414},
  title    = {本科生学位论文格式规范\n题目续行，不续行请删除此行},
  entitle  = {Undergraduate Thesis Format Specification},
  school   = {油气人工智能学院},
  major    = {计算机科学与技术},
  student  = {贾永康},
  teacher  = {假肢羊 \quad 破格正教授},
  datefrom = {1961年\quad 9月\quad 1日},
  dateto   = {2014年\quad 7月\quad 29日}
}
```

`entitle` 为英文题目；如果不需要在英文摘要页显示英文题目，可以留空：

```tex
entitle = {}
```

题目换行使用 `\n`，例如：

```tex
title = {第一行题目\n第二行题目}
```

如果题目只有一行，删除 `\n` 和第二行内容即可。

### 摘要和关键词

打开：

```text
Tex/Frontmatter.tex
```

中文摘要使用：

```tex
\begin{cnabstract}{关键词一；关键词二；关键词三}
这里写中文摘要。
\end{cnabstract}
```

英文摘要使用：

```tex
\begin{enabstract}{Keyword One；Keyword Two；Keyword Three}
Write English abstract here.
\end{enabstract}
```

### 正文章节

章节文件放在 `Tex/` 目录中。新增章节后，在 `Tex/Mainmatter.tex` 中加入：

```tex
\input{Tex/你的章节文件名}
```

例如：

```tex
\input{Tex/Chap_Method}
\input{Tex/Chap_Experiment}
```

### 附录

附录内容放在：

```text
Tex/Appendix.tex
```

模板已经在 `Thesis.tex` 中包含：

```tex
\appendix
\input{Tex/Appendix}
```

因此通常只需要直接编辑 `Tex/Appendix.tex`。附录中的章节会按 `附录 A`、`附录 B` 的形式编号，附录中的图、表、公式也会使用附录编号。

### 参考文献

参考文献数据库：

```text
Biblio/ref.bib
```

正文引用示例：

```tex
这是一个引用示例\cite{jiang1998}。
```

参考文献输出入口在：

```text
Tex/References.tex
```

一般不需要修改。

## 常用 LaTeX 写法

### 图

```tex
\begin{figure}[H]
  \centering
  \includegraphics[width=0.75\textwidth]{Img/fig2-1.png}
  \bicaption{中文图名}{English Figure Title}
  \label{fig:example}
\end{figure}
```

### 表

```tex
\begin{table}[H]
  \centering
  \bicaption{中文表名}{English Table Title}
  \label{tab:example}
  \begin{tabular}{ll}
    \toprule
    列一 & 列二 \\
    \midrule
    内容 & 内容 \\
    \bottomrule
  \end{tabular}
\end{table}
```

### 公式

```tex
\begin{equation}
  E = mc^2
  \label{eq:example}
\end{equation}
```

引用公式：

```tex
如式~\eqref{eq:example} 所示。
```

### 编号列表

模板中常用括号编号列表：

```tex
\begin{enumerate}
  \item 第一项内容。
  \item 第二项内容。
\end{enumerate}
```

渲染为：

```text
(1) 第一项内容。
(2) 第二项内容。
```

## 当前模板排版要点

- 纸张：A4。
- 正文：小四，首行缩进 2 字符。
- 正文全局行距：`\linespread{1.4}`。
- 章标题：黑体，小三，居中，强制新页。
- 二级标题：黑体，四号，1.5 倍行距。
- 三级标题：黑体，小四，1.5 倍行距。
- 页眉：奇数页为“中国石油大学（北京）本科毕业设计（论文）”，偶数页为章节标题。
- 表格正文：五号，1.25 倍行距。
- 图题、表题：中英文双语题注，五号，1.25 倍行距。
- 参考文献：使用 `Biblio/ref.bib` 和 `gbt7714-numerical.bst`。



## 致谢与免责声明

本模板在设计和实现过程中参考了 [ucasthesis 国科大学位论文 LaTeX 模板](https://github.com/mohuangrui/ucasthesis)。模板中现有的姓名、日期、学号、学院名称、专业名称等示例信息均属虚构，仅用于展示排版效果，如有雷同，纯属巧合。



## 清理辅助文件

如果需要清理编译产生的辅助文件，可删除以下类型文件：

```text
*.aux
*.bbl
*.bcf
*.blg
*.log
*.run.xml
*.toc
```

不要删除：

```text
Thesis.tex
Style/
Tex/
Biblio/
Fonts/
Img/
README.md
```

<details>
<summary>供 AI 助手阅读的模板维护说明</summary>

## AI 快速上下文

这是中国石油大学（北京）本科毕业设计（论文）LaTeX 模板目录。当前目录名应为：

```text
CupThesisLatex
```

主文件：

```text
Thesis.tex
```

实际加载的 class 文件：

```tex
\documentclass{Style/cupthesis}
```

因此所有模板级排版应优先修改：

```text
Style/cupthesis.cls
```

不要去改旧的 `cupbthesis.cls` 或 UCAS 的 `ucasthesis.cls`；它们不是当前主模板入口。

## 编译命令

```bash
xelatex -interaction=nonstopmode -halt-on-error Thesis.tex
biber Thesis
xelatex -interaction=nonstopmode -halt-on-error Thesis.tex
xelatex -interaction=nonstopmode -halt-on-error Thesis.tex
```

## 用户已确认或特别敏感的排版点

- 一级标题，也就是章标题，必须强制换页。
- 不要用单页硬分页或局部 `\clearpage` 凑版面，除非是章标题等结构性分页。
- 页眉段后距离 `headsep=30pt` 曾被明确要求不要乱动。
- 正文全局行距当前为 `\linespread{1.4}`。
- 题目换行通过 `title = {...\n...}` 实现，不使用 `titleb`、`title2`。
- 封面字段整体左对齐；封面题目多行字号一致。
- 英文题目配置项为 `entitle`；留空时英文摘要页只显示 `ABSTRACT`。
- 图表中英文题注已按五号、1.25 倍行距处理。
- 表格正文已按五号、1.25 倍行距处理。
- 一级 `enumerate` 当前使用英文括号编号 `(1)`，编号后 `labelsep=0.5em`。
- 第二章顶层 `(1)`、`(2)`、`(3)` 等已改成 `enumerate` 形式；圈号 `①②③` 子列表不要误改。
- 表 2.1 第二列已从 `8.6cm` 调到 `10.2cm`，用于避免“目的或目标”行换行。

## 常见核验命令

查看关键设置：

```bash
rg -n 'top=|headsep|linespread|cup@section@afterskip|setlist\[enumerate,1\]|DeclareCaptionFont|AtBeginEnvironment\{table\}' Style/cupthesis.cls
```

检查旧标题字段残留：

```bash
rg -n 'titleb|title2|The Format Criterion' . -g '*.tex' -g '*.cls'
```

检查 PDF 页数和 A4：

```bash
pdfinfo Thesis.pdf | rg 'Pages|Page size|CreationDate|ModDate'
```

抽查 PDF 文本：

```bash
pdftotext -layout Thesis.pdf - | sed -n '1,120p'
```

## 文件职责

- `Tex/Frontinfo.tex`：封面元数据和英文题目配置。
- `Tex/Frontmatter.tex`：中英文摘要。
- `Tex/Mainmatter.tex`：正文章节入口。
- `Tex/Chap_Intro.tex`：第 1 章示例与规范。
- `Tex/Chap_Guide.tex`：第 2 章图表公式与参考文献示例。
- `Tex/Chap_Printing.tex`：第 3 章打印装订。
- `Tex/Chap_Conclusion.tex`：第 4 章结论。
- `Tex/References.tex`：参考文献输出。
- `Tex/Appendix.tex`：附录。
- `Tex/Backmatter.tex`：致谢。

## 维护建议

1. 改样式前先确认是模板级问题还是示例内容问题。
2. 用户特别关注 Word 模板视觉对齐，汇报时最好给 PDF 实测结果，例如页数、A4、行距基线差、目标段落渲染结果。
3. 若只改示例内容，不要顺手改全局页边距、页眉、行距。
4. 修改后重新编译，并更新交付压缩包。

</details>
