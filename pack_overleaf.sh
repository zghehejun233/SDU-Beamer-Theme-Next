#!/usr/bin/env bash
# 打包 SDU-Beamer-Theme-Next (dev) 为可上传 Overleaf 的 zip
#
# 用法:
#   ./pack_overleaf.sh              精简包（默认）: 面向免费版 Overleaf (LuaLaTeX + Fandol 兜底)
#   ./pack_overleaf.sh --no-bib     去掉 biblatex/biber 与参考文献页，编译更快
#   ./pack_overleaf.sh --full       完整包: 使用仓库原 slide.tex
#   ./pack_overleaf.sh --lite       配合 --full: 删掉 tikz 绘图与代码高亮 frame 减重
#   ./pack_overleaf.sh -o out.zip   指定输出文件名
set -euo pipefail
cd "$(dirname "$0")"

FULL=0
NO_BIB=0
LITE=0
OUT="SDU-Beamer-Theme-overleaf.zip"
while [[ $# -gt 0 ]]; do
    case "$1" in
        --no-bib)     NO_BIB=1; shift ;;
        --lite)       LITE=1; shift ;;
        --full)       FULL=1; shift ;;
        -o|--output)  OUT="$2"; shift 2 ;;
        -h|--help)    sed -n '2,10p' "$0"; exit 0 ;;
        *) echo "未知参数: $1" >&2; exit 1 ;;
    esac
done

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
PKG="$STAGE/SDU-Beamer-Theme-Next"
mkdir -p "$PKG/img/Example"

cp -p ref.bib README.md *.sty "$PKG/"
cp -p img/Example/SDU.png img/Example/SimpleDistributedStorageArchitecture.png "$PKG/img/Example/"

# 优先使用已预转换的矢量 SDU.pdf
if [[ ! -f img/Example/SDU.pdf ]]; then
    epstopdf img/Example/SDU.eps --outfile=img/Example/SDU.pdf 2>/dev/null \
        || gs -dNOPAUSE -dBATCH -sDEVICE=pdfwrite -sOutputFile=img/Example/SDU.pdf img/Example/SDU.eps
fi
cp -p img/Example/SDU.pdf "$PKG/img/Example/"

if [[ $FULL -eq 1 ]]; then
    cp -p slide.tex "$PKG/slide.tex"
else
    cat > "$PKG/slide.tex" <<'EOF'
% !TeX program = lualatex
% SDU-Beamer-Theme-Next (dev) -- 精简示例 (面向 Overleaf，Compiler 请选 LuaLaTeX)
\documentclass[aspectratio=169]{beamer}

\usetheme{SDU}

% 参考文献 / Bibliography
\usepackage[style=numeric-comp, backend=biber]{biblatex}
\addbibresource{ref.bib}

\author{山东大学某某}
\title{SDU Beamer Theme}
\subtitle{山大风格 Beamer 模板}
\institute{山东大学 某学院}
\date{\today}

\begin{document}

\begin{frame}[plain,noframenumbering]
    \titlepage
\end{frame}

\begin{frame}[plain,noframenumbering]{目录}
    \tableofcontents
\end{frame}

\section{简介}

\begin{frame}{模板简介}
    \begin{itemize}
        \item 山东大学 Beamer 极简现代主题，主色为屏显校准山大红（\texttt{\#9B1B26}）
        \item 自动探测系统与 TeX Live 字体（含 Fira Sans / Fira Math / FandolHei 兜底）
        \item 请在 Overleaf Menu $\rightarrow$ Compiler 中选择 \textbf{LuaLaTeX}
    \end{itemize}
\end{frame}

\section{排版示例}

\begin{frame}{列表与 Callout 块环境}
    \begin{columns}
        \column{0.48\textwidth}
        \begin{itemize}
            \item 无序列表第一项
            \item 无序列表第二项
        \end{itemize}
        \begin{enumerate}
            \item 有序列表第一项
            \item 有序列表第二项
        \end{enumerate}
        \column{0.48\textwidth}
        \begin{block}{普通块}
            块环境正文
        \end{block}
        \begin{alertblock}{警示块}
            警示块正文
        \end{alertblock}
        \begin{exampleblock}{示例块}
            示例块正文
        \end{exampleblock}
    \end{columns}
\end{frame}

\begin{frame}{数学公式}
    麦克斯韦方程组：
    \begin{align}
        \nabla\cdot\mathbf{E}  & = \frac{\rho}{\varepsilon_0} \\
        \nabla\times\mathbf{B} & = \mu_0\mathbf{J}
            + \mu_0\varepsilon_0\frac{\partial\mathbf{E}}{\partial t}
    \end{align}
\end{frame}

\begin{frame}{三线表与插图}
    \begin{columns}
        \column{0.5\textwidth}
        \begin{table}
            \begin{tabular}{lcc}
                \toprule
                \textbf{项目} & \textbf{甲} & \textbf{乙} \\
                \midrule
                行一 & 1 & 2 \\
                行二 & 3 & 4 \\
                \bottomrule
            \end{tabular}
        \end{table}
        \column{0.45\textwidth}
        \begin{figure}
            \includegraphics[width=0.55\linewidth]{img/Example/SDU.pdf}
        \end{figure}
    \end{columns}
\end{frame}

\section{参考文献}

\begin{frame}[allowframebreaks]{参考文献}
    \nocite{*}
    \printbibliography
\end{frame}

\makethanks[欢迎批评指正 · Q\&A]{Thanks!}

\end{document}
EOF
fi

if [[ $NO_BIB -eq 1 ]]; then
    python3 - "$PKG/slide.tex" <<'PYEOF'
import re, sys
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
s = re.sub(r'^\\usepackage\[style=numeric-comp, backend=biber\]\{biblatex\}\n?', '', s, flags=re.M)
s = re.sub(r'^\\addbibresource\{ref\.bib\}\n?', '', s, flags=re.M)
s = re.sub(r'\\subsection\{参考文献\}.*?\\printbibliography\s*\n\\end\{frame\}\n', '', s, flags=re.S)
s = re.sub(r'\\section\{(References|参考文献)\}.*?\\printbibliography\s*\n\\end\{frame\}\n', '', s, flags=re.S)
s = re.sub(r'\\cite\{[^}]*\}', '', s)
s = s.replace('\\section{代码与参考文献}', '\\section{代码}')
open(p, "w", encoding="utf-8").write(s)
PYEOF
fi

if [[ $LITE -eq 1 && $FULL -eq 1 ]]; then
    python3 - "$PKG/slide.tex" <<'PYEOF'
import re, sys
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
frame_re = re.compile(r'\\begin\{frame\}.*?\\end\{frame\}\n?', re.S)
def heavy(m):
    body = m.group(0)
    return 'lstlisting' in body or 'tikzpicture' in body
s = frame_re.sub(lambda m: '' if heavy(m) else m.group(0), s)
for _ in range(10):
    s2 = re.sub(r'\\subsection\{[^}]*\}\s*(?=\\subsection|\\section|\\end\{document\}|\\makethanks)', '', s)
    s2 = re.sub(r'\\section\{[^}]*\}\s*(?=\\section|\\end\{document\}|\\makethanks)', '', s2)
    if s2 == s:
        break
    s = s2
open(p, "w", encoding="utf-8").write(s)
PYEOF
fi

OUT_ABS="$(python3 -c 'import os,sys; print(os.path.abspath(sys.argv[1]))' "$OUT")"
( cd "$STAGE" && zip -rq "$OUT_ABS" SDU-Beamer-Theme-Next )

SIZE=$(du -h "$OUT_ABS" | cut -f1)
echo "已生成: $OUT ($SIZE)"
echo "提示: 上传至 Overleaf 后，请在 Menu -> Compiler 中切换为 LuaLaTeX。"
