#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
mkdir -p build
latexmk -pdf -halt-on-error -interaction=nonstopmode -synctex=1 -outdir=build main.tex
test -s build/main.pdf
echo "PDF generado en build/main.pdf"
