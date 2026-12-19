#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if [[ -d build ]]; then
    latexmk -c -outdir=build main.tex
fi
echo "Archivos auxiliares eliminados (se conserva el PDF)."
