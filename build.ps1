$ErrorActionPreference = "Stop"
Push-Location $PSScriptRoot
try {
    New-Item -ItemType Directory -Force -Path build | Out-Null
    latexmk -pdf -halt-on-error -interaction=nonstopmode -synctex=1 -outdir=build main.tex
    if ($LASTEXITCODE -ne 0) { throw "latexmk termino con codigo $LASTEXITCODE" }
    if (-not (Test-Path build/main.pdf -PathType Leaf)) { throw "No se genero el PDF." }
    if ((Get-Item build/main.pdf).Length -eq 0) { throw "El PDF esta vacio." }
    Write-Host "PDF generado en build/main.pdf"
} finally {
    Pop-Location
}
