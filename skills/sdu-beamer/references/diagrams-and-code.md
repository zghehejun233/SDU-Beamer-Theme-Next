# Diagrams, Charts & Code Components Reference

## 1. TikZ Semantic Styles (`beamerinnerthemeSDU.sty`)

Preloaded TikZ libraries: `arrows.meta`, `positioning`, `calc`, `fit`, `backgrounds`, `shapes.geometric`.

Available styles:
- `sdu box`: standard rounded node (`sduCodeBg` fill, `sduCodeBorder` stroke)
- `sdu box accent`: highlighted node (`sduAccent!6!white` fill, `sduAccentDark` bold text)
- `sdu box muted`: secondary node (`white` fill, `sduMuted` text)
- `sdu group`: dashed subsystem container for `fit=(...)`
- `sdu arrow` / `sdu arrow accent`: `Stealth` arrows
- `sdu note`: `scriptsize` muted annotation

Always place edges and `sdu group` containers inside `\begin{pgfonlayer}{background} ... \end{pgfonlayer}`:

```latex
\begin{tikzpicture}[node distance=0.8cm and 0.9cm]
  \node[sdu box] (a) {Input};
  \node[sdu box accent, right=of a] (b) {Core Model};
  \node[sdu box, right=of b] (c) {Output};
  \begin{pgfonlayer}{background}
    \node[sdu group, fit=(b), label={[sdu note]above:Pipeline}] {};
    \draw[sdu arrow accent] (a) -- (b);
    \draw[sdu arrow accent] (b) -- (c);
  \end{pgfonlayer}
\end{tikzpicture}
```

---

## 2. PGFPlots Auto-Theme (`sdu plot`)

Load `\usepackage{pgfplots}\pgfplotsset{compat=1.18}` in the document preamble; the theme automatically registers `sdu cycle` and `sdu plot`:

```latex
\begin{tikzpicture}
  \begin{axis}[
    sdu plot,
    width=0.9\textwidth,
    height=3.6cm,
    xlabel={Epoch},
    ylabel={Accuracy (\%)},
    legend pos=south east,
  ]
    \addplot coordinates {(1,81.2) (2,87.5) (3,91.4) (4,93.6) (5,94.8)};
    \addlegendentry{Ours}
    \addplot coordinates {(1,79.8) (2,84.9) (3,88.6) (4,91.0) (5,92.5)};
    \addlegendentry{Baseline}
  \end{axis}
\end{tikzpicture}
```

---

## 3. KPI Metric Cards & Takeaway Bar

```latex
\begin{columns}[T]
  \begin{column}{0.32\textwidth}
    \sdumetric{94.8\%}{Top-1 Accuracy}{+2.3\% vs. Baseline}
  \end{column}
  \begin{column}{0.32\textwidth}
    \sdumetric[sduPlot2]{2.4\texttimes}{Throughput}{Vector PDF output}
  \end{column}
  \begin{column}{0.32\textwidth}
    \sdumetric[sduPlot3]{0}{Warnings}{Clean LuaLaTeX build}
  \end{column}
\end{columns}

\sdutakeaway{One-sentence core finding summarized at the bottom of the slide.}
```

---

## 4. Piton Light-Mode Code Cards (`[fragile]` required)

With header bar (`sducode`):
```latex
\begin{sducode}[fib.py]{Python}
def fib(n: int) -> int:
    return n if n < 2 else fib(n - 1) + fib(n - 2)
\end{sducode}
```

Headerless compact card (`sducode*`):
```latex
\begin{sducode*}{bash}[line-numbers=false]
latexmk
\end{sducode*}
```
