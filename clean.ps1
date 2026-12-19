$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot
try {
    if (Test-Path build -PathType Container) {
        latexmk -c -outdir=build main.tex
        if ($LASTEXITCODE -ne 0) { throw "latexmk termino con codigo $LASTEXITCODE" }
    }
    Write-Host "Archivos auxiliares eliminados (se conserva el PDF)."
} finally {
    Pop-Location
}
