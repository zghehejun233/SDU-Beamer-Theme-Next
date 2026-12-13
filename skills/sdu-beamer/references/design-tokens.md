# Design Tokens & Architecture Reference

## Modular 5-File Architecture

| File | Responsibility |
| --- | --- |
| `beamerthemeSDU.sty` | Entry point, `pgfopts` option routing, core package loading, `lang=zh` localization |
| `beamercolorthemeSDU.sty` | Color tokens, dynamic tint `colorlet`s, 6-color plot palette, `\sdusetaccent` |
| `beamerfontthemeSDU.sty` | Cross-platform font auto-detection, CJK `Scale=0.92`, `Fira Math`, typographic scale |
| `beamerouterthemeSDU.sty` | Margins, `frametitle`, language-aware `footline`, clamped progress bar, adaptive `[border]` |
| `beamerinnerthemeSDU.sty` | `title page`, TOC, `section page`, `standout`, `\makethanks`, callouts, `piton`/`listings`, TikZ/PGFPlots styles, `\sdutag`/`\sdumetric`/`\sdutakeaway` |

`SDU.sty` remains as a compatibility shim (`\usetheme{SDU}`).

---

## Color Tokens (`beamercolorthemeSDU.sty`)

### Brand & Neutral Palette
| Token | Value | Role |
| --- | --- | --- |
| `sduRed` | `#9B1B26` (or CMYK `26,100,100,28` under `[print]`) | Primary brand red |
| `sduAccent` | `sduRed` (mutable via `\sdusetaccent`) | Active accent |
| `sduAccentDark` | `sduAccent!78!black` | Darkened accent for links & accent box text |
| `sduInk` | `#1E232A` | Primary body text |
| `sduMuted` | `#646D78` | Secondary text, captions, footline |
| `sduDark` | `#1A1D21` | Dark canvas (`sectionpage=dark`, `standout=dark`) |
| `sduSurface` | `#F6F7F9` | Light surface & `block=gray` background |
| `sduRule` | `#E4E7EC` | Hairlines & progress bar track |

### Semantic Status & Tints
| Token | Value | Role |
| --- | --- | --- |
| `sduAlert` / `sduAlertBg` | `#B83A14` / `sduAlert!5!white` | Alert callout |
| `sduExample` / `sduExampleBg` | `#0F6E4A` / `sduExample!5!white` | Example callout |
| `sduProofBar` / `sduProofBg` | `#8C95A1` / `sduSurface` | Proof block |
| `sduSectionBg` / `sduSectionGhost` | `sduAccent!5!white` / `sduAccent!14!white` | Light section divider |

### 6-Color Data Visualization Palette
| Token | Value | Role |
| --- | --- | --- |
| `sduPlot1` | `sduAccent` (`#9B1B26`) | Series 1 (primary method) |
| `sduPlot2` | `#255C99` | Series 2 (deep academic blue) |
| `sduPlot3` | `#0F6E4A` | Series 3 (pine green) |
| `sduPlot4` | `#C26A1B` | Series 4 (warm amber) |
| `sduPlot5` | `#5A3EA8` | Series 5 (editorial violet) |
| `sduPlot6` | `#646D78` | Series 6 (slate gray) |

### Code Card Palette
`sduCodeBg` (`#F8F9FB`), `sduCodeHeader` (`#F0F2F6`), `sduCodeBorder` (`#E1E5EC`), `sduCodeKw` (`#9B1B26`), `sduCodeFn` (`#5A3EA8`), `sduCodeType` (`#0F6B7A`), `sduCodePre` (`#9A5510`), `sduCodeStr` (`#1E6B4B`), `sduCodeDoc` (`#63707E`), `sduCodeNum` (`#B84A14`), `sduCodeCom` (`#7B8490`), `sduCodeOp` (`#4B5563`), `sduCodeLineNo` (`#9AA3AF`).

---

## Font Fallback Cascade (`beamerfontthemeSDU.sty`)

- **Latin**: `Fira Sans` -> `Inter` -> `Helvetica Neue`
- **Mono**: `Fira Mono` (`Scale=0.90`) -> `JetBrains Mono` (`Scale=0.88`)
- **Math**: `Fira Math` (via `unicode-math`, disable with `mathfont=cm`)
- **CJK**: `Noto Sans CJK SC` -> `Source Han Sans SC` -> `PingFang SC` -> `Microsoft YaHei` -> `FandolHei` (`Scale=0.92`)
