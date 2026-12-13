# SDU-Beamer-Theme-Next

[![Build](https://img.shields.io/github/actions/workflow/status/zghehejun233/SDU-Beamer-Theme-Next/online_compile.yml?branch=main)](https://github.com/zghehejun233/SDU-Beamer-Theme-Next/actions/workflows/online_compile.yml)
[![License](https://img.shields.io/github/license/zghehejun233/SDU-Beamer-Theme-Next)](LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/zghehejun233/SDU-Beamer-Theme-Next/main)](https://github.com/zghehejun233/SDU-Beamer-Theme-Next/commits/main)
![Engine](https://img.shields.io/badge/engine-LuaLaTeX-blue)

> **主风格**：Moloch / Jacquenetta 极简学术风精雕版。标准 Beamer 五文件模块化架构、跨平台字体自动探测、**Fira Math** 数学协调、左竖条轻量 Callout、`piton` 亮色代码卡片、浅色章节页（可选深色）与开箱即编译体验。
> 如需经典传统版式，可参考上游 [ShinoharaHaruna/SDU-Beamer-Theme](https://github.com/ShinoharaHaruna/SDU-Beamer-Theme) 的 `main` 分支。

SDU 的 Beamer 主题，用于学术报告、论文和演讲。

[English version](./README_EN.md)

## 预览

![main_page](./img/README/main_page.png)

![instance1](./img/README/instance1.png)

![instance2](./img/README/instance2.png)

## 主题选项与常用命令

在导言区使用 `\usetheme[...]{SDU}`（旧写法 `\usepackage{SDU}` 仍兼容）：

| 选项 | 可选值 | 默认值 | 说明 |
| --- | --- | --- | --- |
| `border` | 布尔 | `false` | 页面自适应外框（深色页自动反色） |
| `progressbar` | `bottom` / `frametitle` / `none` | `bottom` | 进度条位置 |
| `sectionpage` | `light` / `dark` / `accent` / `none` | `light` | 章节过渡页样式 |
| `sectiontoc` | 布尔 | `true` | 章节过渡页是否展示本节子目录概览 |
| `standout` | `light` / `accent` / `dark` | `light` | `[standout]` 强调页背景风格 |
| `block` | `tinted` / `gray` | `tinted` | Callout 块底色风格 |
| `numbering` | `fraction` / `counter` / `none` | `fraction` | 页码格式（`X / N` 或 `X`） |
| `mathfont` | `fira` / `cm` | `fira` | Fira Math 或 Computer Modern 数学字体 |
| `lang` | `zh` / `en` | `zh` | 图/表/定理/证明及页脚校名语言（`山东大学` / `Shandong University`） |
| `color` / `print` | `screen` / `print` | `screen` | 屏显校准 sRGB（`#9B1B26`）或印刷 CMYK |
| `nofonts` | 布尔 | `false` | 关闭内置字体探测，手动配置字体 |

常用辅助命令与环境：
- `\sdusetaccent{<color>}`：一键更换整套强调色与块底色 tint
- `\sdulogo{<path>}` / `\sdufoottext{<text>}`：自定义页脚与封面校徽路径（留空则隐藏）及页脚文字
- `\begin{frame}[standout] ... \end{frame}`：强调页（默认浅暖红底，可选 `dark` / `accent`）
- `\sdutag[color]{text}`：极简语义胶囊标签（如 `\sdutag{推荐}`）
- `\begin{sducode}[文件名]{语言} ... \end{sducode}` / `sducode*`：基于 `piton` 的亮色代码卡片（零 Python / `-shell-escape` 依赖，兼容 `listings`）
- `\sdumetric[color]{数值}{标签}{补充说明}`：实验/汇报 KPI 指标卡
- `\sdutakeaway[label]{结论}`：页底一句话结论条
- **TikZ 与 PGFPlots**：预置 `sdu box` / `sdu box accent` / `sdu group` / `sdu arrow` 语义节点与箭头；加载 `pgfplots` 后自动注册 6 色学术色板（`sduPlot1`–`sduPlot6`）与 `\begin{axis}[sdu plot]`
- **AI Agent Skill**：仓库内置 [skills/sdu-beamer/SKILL.md](./skills/sdu-beamer/SKILL.md) 与 [AGENTS.md](./AGENTS.md)，可直接配合 AI 辅助编写与视觉自检
- `\makethanks[副标题]{Thanks!}`：无页脚、不计页码的致谢/Q&A 尾页
- `\appendix`：搭配内置 `appendixnumberbeamer`，备份页不计入主篇总页数

## 主题文件结构

- `beamerthemeSDU.sty`：主题入口与 `pgfopts` 选项路由
- `beamercolorthemeSDU.sty`：Design Tokens 色板与语义配色
- `beamerfontthemeSDU.sty`：跨平台字体探测、缩放与 Fira Math
- `beamerouterthemeSDU.sty`：帧标题、页脚、防溢出进度条与自适应边框
- `beamerinnerthemeSDU.sty`：封面、目录、章节页、Callout、代码块与致谢页

## 编译

推荐直接使用 `latexmk`（仓库 `.latexmkrc` 已配置 LuaLaTeX + `biber` 自动收敛）：

```bash
latexmk
```

手动等价命令：

```bash
lualatex slide.tex
biber slide
lualatex slide.tex
lualatex slide.tex
```

VS Code `LaTeX Workshop` 用户可配置 `lualatex -> biber -> lualatex * 2` recipe。

## 字体

本仓库不随仓库分发大体积字体，开箱自动探测系统与 TeX Live 字体：
- **拉丁文**：`Fira Sans` / `Fira Mono`（TeX Live 内置，自动回退 `Inter` / `Helvetica Neue`）
- **数学**：`Fira Math`（TeX Live 内置，可通过 `mathfont=cm` 切回 Computer Modern）
- **中文**：`Noto Sans CJK SC` $\rightarrow$ `Source Han Sans SC` $\rightarrow$ `PingFang SC` $\rightarrow$ `Microsoft YaHei` $\rightarrow$ `FandolHei`（统一 `Scale=0.92` 对齐西文视觉体量）

如需完全接管字体，传入 `\usetheme[nofonts]{SDU}` 后自行使用 `fontspec` / `luatexja-fontspec` 配置即可。

## Overleaf 打包

使用仓库自带脚本生成适配 Overleaf（LuaLaTeX）的精简压缩包：

```bash
./pack_overleaf.sh --no-bib
```

上传后请在 Overleaf **Menu $\rightarrow$ Compiler** 中将编译器切换为 **LuaLaTeX**。

## 感谢

- 原项目与演进：[ShinoharaHaruna/SDU-Beamer-Theme](https://github.com/ShinoharaHaruna/SDU-Beamer-Theme)、[SDU-Beamer-Theme (Ura)](https://www.overleaf.com/latex/templates/sdu-beamer-theme/vfnkydnwgrvc)、[PKU-Beamer-Theme](https://github.com/inFaaa/PKU-Beamer-Theme)、[THU-Beamer-Theme](https://github.com/tuna/THU-Beamer-Theme)
- 山大矢量校徽：[jshmsjh/SDU-Beamer-Theme](https://github.com/jshmsjh/SDU-Beamer-Theme)
- 设计语言参考：[Moloch](https://github.com/jolars/moloch) 与 [Jacquenetta](https://github.com/smanchajm/Jacquenetta-beamer-theme)

## 协议

本仓库遵循 *MIT 协议*。
