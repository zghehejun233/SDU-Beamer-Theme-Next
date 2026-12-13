# AGENTS.md — SDU-Beamer-Theme-Next (`dev`)

- **Skill**: Read `skills/sdu-beamer/SKILL.md` before authoring or modifying slides, theme `.sty` files, TikZ/PGFPlots diagrams, or `piton` code cards.
- **Engine & Build**: Always compile with `latexmk` (configured in `.latexmkrc` for `LuaLaTeX` + `biber`). Do not use `xeCJK` or `bibtex`.
- **Architecture**: Keep theme concerns separated across `beamerthemeSDU.sty` (options & orchestration), `beamercolorthemeSDU.sty` (tokens & palette), `beamerfontthemeSDU.sty` (cross-platform fonts & `Fira Math`), `beamerouterthemeSDU.sty` (header/footline/progress bar/border), and `beamerinnerthemeSDU.sty` (cover/TOC/section/callout/code/diagrams).
- **Verification**: Ensure `slide.log` has 0 errors, 0 `Overfull` warnings, and 0 `Missing character` warnings. Visually inspect rendered PNGs (`pdftoppm -png -r 150`) for layout, alignment, and contrast, and clean auxiliary files (`latexmk -c`) before finishing.
