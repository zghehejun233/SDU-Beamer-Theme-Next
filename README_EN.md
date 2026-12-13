# SDU-Beamer-Theme-Next

[![Build](https://img.shields.io/github/actions/workflow/status/zghehejun233/SDU-Beamer-Theme-Next/online_compile.yml?branch=main)](https://github.com/zghehejun233/SDU-Beamer-Theme-Next/actions/workflows/online_compile.yml)
[![License](https://img.shields.io/github/license/zghehejun233/SDU-Beamer-Theme-Next)](LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/zghehejun233/SDU-Beamer-Theme-Next/main)](https://github.com/zghehejun233/SDU-Beamer-Theme-Next/commits/main)
![Engine](https://img.shields.io/badge/engine-LuaLaTeX-blue)

> **Primary Theme**: Refined Moloch / Jacquenetta minimalist academic redesign — 5-file modular Beamer architecture, cross-platform font auto-detection, **Fira Math** typography, unified left-bar callouts, `piton` light code cards, light-tinted section dividers (optional dark), and out-of-the-box LuaLaTeX compilation.
> For the classic legacy layout, see `main` on [ShinoharaHaruna/SDU-Beamer-Theme](https://github.com/ShinoharaHaruna/SDU-Beamer-Theme).

An SDU Beamer theme for academic talks, thesis defenses, and presentations.

[中文版](./README.md)

## Preview

![main_page](./img/README/main_page.png)

![instance1](./img/README/instance1.png)

![instance2](./img/README/instance2.png)

## Theme Options & Helpers

Load with `\usetheme[...]{SDU}` (legacy `\usepackage{SDU}` still works):

| Option | Values | Default | Description |
| --- | --- | --- | --- |
| `border` | boolean | `false` | Adaptive page border (auto-inverts on dark frames) |
| `progressbar` | `bottom` / `frametitle` / `none` | `bottom` | Progress bar placement |
| `sectionpage` | `light` / `dark` / `accent` / `none` | `light` | Section divider style |
| `sectiontoc` | boolean | `true` | Show current section's subsection outline on section page |
| `standout` | `light` / `accent` / `dark` | `light` | `[standout]` frame style |
| `block` | `tinted` / `gray` | `tinted` | Callout background tinting |
| `numbering` | `fraction` / `counter` / `none` | `fraction` | Frame numbering style (`X / N` or `X`) |
| `mathfont` | `fira` / `cm` | `fira` | Fira Math or Computer Modern math font |
| `lang` | `zh` / `en` | `zh` | Figure/table/theorem labels & footline university name (`山东大学` / `Shandong University`) |
| `color` / `print` | `screen` / `print` | `screen` | Screen-calibrated sRGB (`#9B1B26`) or print CMYK |
| `nofonts` | boolean | `false` | Disable built-in font detection for manual setup |

Helper macros & environments:
- `\sdusetaccent{<color>}`: recolor the entire deck accent and tinted callouts
- `\sdulogo{<path>}` / `\sdufoottext{<text>}`: customize logo path (empty to hide) and footline label
- `\begin{frame}[standout] ... \end{frame}`: centered emphasis frame (light-tinted by default, optional `dark` / `accent`)
- `\sdutag[color]{text}`: minimalist pill badge (e.g. `\sdutag{Recommended}`)
- `\begin{sducode}[filename]{language} ... \end{sducode}` / `sducode*`: light-mode code cards powered by `piton` (zero Python / `-shell-escape`, `listings` fallback supported)
- `\sdumetric[color]{value}{label}{delta}`: KPI metric card
- `\sdutakeaway[label]{text}`: bottom key-takeaway bar
- **TikZ & PGFPlots**: built-in `sdu box` / `sdu box accent` / `sdu group` / `sdu arrow` styles; loading `pgfplots` auto-registers the 6-color palette (`sduPlot1`–`sduPlot6`) and `\begin{axis}[sdu plot]`
- **AI Agent Skill**: includes [skills/sdu-beamer/SKILL.md](./skills/sdu-beamer/SKILL.md) and [AGENTS.md](./AGENTS.md) for AI-assisted authoring and visual verification
- `\makethanks[subtitle]{Thanks!}`: clean unnumbered closing slide without footline
- `\appendix`: isolates backup Q&A slides from main frame numbering via `appendixnumberbeamer`

## Compilation

Run `latexmk` (configured in `.latexmkrc` for LuaLaTeX + `biber`):

```bash
latexmk
```

Manual equivalent:

```bash
lualatex slide.tex
biber slide
lualatex slide.tex
lualatex slide.tex
```

## Fonts

No large font binaries are bundled in this repository. The theme auto-detects system and TeX Live fonts out of the box:
- **Latin**: `Fira Sans` / `Fira Mono` (bundled in TeX Live, falling back to `Inter` / `Helvetica Neue`)
- **Math**: `Fira Math` (bundled in TeX Live; pass `mathfont=cm` to revert to Computer Modern)
- **Chinese**: `Noto Sans CJK SC` $\rightarrow$ `Source Han Sans SC` $\rightarrow$ `PingFang SC` $\rightarrow$ `Microsoft YaHei` $\rightarrow$ `FandolHei` (`Scale=0.92`)

Pass `\usetheme[nofonts]{SDU}` to manage fonts manually.

## Overleaf Packaging

```bash
./pack_overleaf.sh --no-bib
```

Upload the generated zip to Overleaf and set **Menu $\rightarrow$ Compiler** to **LuaLaTeX**.

## Credit

- Upstream & lineage: [ShinoharaHaruna/SDU-Beamer-Theme](https://github.com/ShinoharaHaruna/SDU-Beamer-Theme), [SDU-Beamer-Theme (Ura)](https://www.overleaf.com/latex/templates/sdu-beamer-theme/vfnkydnwgrvc), [PKU-Beamer-Theme](https://github.com/inFaaa/PKU-Beamer-Theme), [THU-Beamer-Theme](https://github.com/tuna/THU-Beamer-Theme)
- Vector SDU emblem: [jshmsjh/SDU-Beamer-Theme](https://github.com/jshmsjh/SDU-Beamer-Theme)
- Design language inspired by [Moloch](https://github.com/jolars/moloch) and [Jacquenetta](https://github.com/smanchajm/Jacquenetta-beamer-theme)

## License

MIT License.
