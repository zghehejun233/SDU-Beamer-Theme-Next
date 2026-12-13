---
name: sdu-beamer
description: Author, style, diagram, and visually verify LaTeX Beamer presentations using SDU-Beamer-Theme-Next (dev branch). Use when writing or editing SDU Beamer slides, customizing theme options or color tokens, drawing TikZ/PGFPlots diagrams, embedding piton code cards, or compiling and inspecting PDF slide output.
---

# SDU-Beamer-Theme-Next Skill

## Design Philosophy

- **Visual lineage**: Moloch / Jacquenetta minimalist academic aesthetic — crisp white canvas, generous whitespace, left-aligned bold sans-serif titles, zero top navigation bars, bottom progress bar, unified left-bar callouts, and light-tinted section dividers.
- **Engine**: **LuaLaTeX** (`latexmk` via `.latexmkrc` -> `lualatex -> biber -> lualatex`). Never fall back to `xeCJK`, `Arial`, `Times New Roman`, or `calligra`.
- **Brand accent**: Screen-calibrated SDU Red `#9B1B26` (`sduRed` / `sduAccent`), with `[print]` CMYK mode and `\sdusetaccent{<color>}` dynamic recoloring.

---

## Theme Options & Helper API

Load in preamble with `\usetheme[...]{SDU}`:

| Option | Values | Default | Notes |
| --- | --- | --- | --- |
| `border` | boolean | `false` | Adaptive page border (auto-inverts on dark frames) |
| `progressbar` | `bottom` / `frametitle` / `none` | `bottom` | Clamped progress bar placement |
| `sectionpage` | `light` / `dark` / `accent` / `none` | `light` | Section divider style |
| `sectiontoc` | boolean | `true` | Show current section's subsection outline on section page |
| `standout` | `light` / `accent` / `dark` | `light` | `[standout]` emphasis frame style |
| `block` | `tinted` / `gray` | `tinted` | Callout background tinting |
| `numbering` | `fraction` / `counter` / `none` | `fraction` | Footline numbering (`X / N` or `X`) |
| `mathfont` | `fira` / `cm` | `fira` | `Fira Math` or Computer Modern math |
| `lang` | `zh` / `en` | `zh` | Labels (`图`/`表`/`定理`/`证明`, date, `结论`/`Takeaway`, and footline school name `山东大学` / `Shandong University`) |
| `color` / `print` | `screen` / `print` | `screen` | Screen sRGB `#9B1B26` vs official CMYK `(26,100,100,28)` |
| `nofonts` | boolean | `false` | Disable built-in font auto-detection |

Key macros and environments:
- `\sdusetaccent{<color>}`: recolor accent, tinted callouts, progress bar, links, and section dividers together.
- `\sdulogo{<path>}` / `\sdufoottext{<text>}`: override or hide (`{}`) logo and footline school name.
- `\begin{frame}[standout] ... \end{frame}`: centered emphasis slide (unnumbered, plain).
- `\makethanks[subtitle]{Thanks!}`: clean unnumbered closing slide without footline.
- `\sdutag[color]{text}`: inline minimalist pill badge.
- `\sdumetric[color]{value}{label}{delta}`: KPI metric card.
- `\sdutakeaway[label]{text}`: bottom conclusion callout bar.
- `\begin{sducode}[filename]{language}[piton-opts] ... \end{sducode}` and `sducode*`: light-mode `piton` code cards.
- `\appendix`: isolates backup slides via `appendixnumberbeamer` so they do not inflate main deck page counts.

For full token tables and diagram/code snippets, read:
- [design-tokens.md](./references/design-tokens.md)
- [diagrams-and-code.md](./references/diagrams-and-code.md)

---

## Authoring & Typography Guardrails

1. **Always add `[fragile]`** to any `frame` containing `sducode`, `sducode*`, `Piton`, or `lstlisting`.
2. **Never use legacy tokens**: use `sduAccent` (not `peaking`) and `sduInk` / `sduMuted` / `sduPlot1..6`.
3. **Code highlighting fallback**: `piton` natively parses `Python`, `C`, `OCaml`, `SQL`, `minimal`, `verbatim`, plus theme-defined `bash`. For unsupported languages, fall back to `\begin{lstlisting}[language=...]` (already styled in `beamerinnerthemeSDU.sty`).
4. **Keep slides breathable**: avoid cramming dense tables or >2 callouts onto one 16:9 frame; use `\small` or `\arraystretch` adjustments if a table approaches vertical limits.
5. **Logo paths**: keep `\sdulogo{}` guarded or pointing to `img/Example/SDU.pdf` (vector PDF avoids per-page `epstopdf` overhead).

---

## Compile -> Render -> Visual QA Verification Loop

After editing any `.tex` or `.sty` file, run:

```bash
latexmk -interaction=nonstopmode slide.tex
grep -E "Warning|Error|Overfull|Missing character" slide.log
```

Target: **0 Error, 0 Overfull, 0 Missing character**.

Render modified or representative slides for visual inspection:

```bash
pdftoppm -png -r 150 -f <page> -l <page> -singlefile slide.pdf preview_p<page>
```

Inspect the rendered PNGs for:
- Clean margins, no clipped edges or overlapping labels,
- Background-layer TikZ edges sitting cleanly behind nodes,
- Balanced footline alignment and clamped progress bar,
- Crisp `Fira Math` + CJK alignment and readable code card contrast.

Clean auxiliary files before finishing (`latexmk -c slide.tex && rm -f slide.run.xml slide.bbl`).
