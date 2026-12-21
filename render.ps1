<#
.SYNOPSIS
    Validates and renders all PlantUML diagrams in ./diagrams to SVG and 300 DPI PNG.

.DESCRIPTION
    Automatically locates Java and downloads PlantUML v1.2025.2 into ./tools/plantuml.jar
    if not already present. Outputs are saved to ./output/svg and ./output/png.

.EXAMPLE
    .\render.ps1
    .\render.ps1 -CheckOnly
    .\render.ps1 -Format svg
#>
param(
    [ValidateSet("all", "svg", "png")]
    [string]$Format = "all",
    [int]$Dpi = 300,
    [switch]$CheckOnly
)

$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$DiagramsDir = Join-Path $RootDir "diagrams"
$ToolsDir = Join-Path $RootDir "tools"
$PlantUmlJar = Join-Path $ToolsDir "plantuml.jar"
$SvgOutDir = Join-Path $RootDir "output\svg"
$PngOutDir = Join-Path $RootDir "output\png"
$PlantUmlUrl = "https://github.com/plantuml/plantuml/releases/download/v1.2025.2/plantuml-1.2025.2.jar"

# Locate Java executable (prefer JAVA_HOME or direct JDK install over Oracle javapath stub)
$JavaExe = $null
if ($env:JAVA_HOME -and (Test-Path (Join-Path $env:JAVA_HOME "bin\java.exe"))) {
    $JavaExe = Join-Path $env:JAVA_HOME "bin\java.exe"
}
if (-not $JavaExe) {
    $Candidate = Get-ChildItem -Path "C:\Program Files\Java" -Filter "java.exe" -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -notmatch "jre" } |
        Sort-Object FullName -Descending |
        Select-Object -First 1
    if ($Candidate) {
        $JavaExe = $Candidate.FullName
    }
}
if (-not $JavaExe) {
    $JavaExe = (Get-Command java -ErrorAction SilentlyContinue).Source
}
if (-not $JavaExe) {
    throw "Java runtime not found. Please install Java (JDK/JRE 11+) and re-run."
}

# Ensure PlantUML JAR is available
if (-not (Test-Path $PlantUmlJar)) {
    New-Item -ItemType Directory -Force -Path $ToolsDir | Out-Null
    Write-Host "Downloading PlantUML v1.2025.2..." -ForegroundColor Cyan
    Invoke-WebRequest -Uri $PlantUmlUrl -OutFile $PlantUmlJar -UseBasicParsing
}

$PumlFiles = Join-Path $DiagramsDir "*.puml"
$LimitSize = "-DPLANTUML_LIMIT_SIZE=16384"

Write-Host "Checking PlantUML syntax..." -ForegroundColor Cyan
& $JavaExe $LimitSize -jar $PlantUmlJar -checkonly $PumlFiles
if ($LASTEXITCODE -ne 0) {
    throw "PlantUML syntax check failed (exit code $LASTEXITCODE)."
}

if ($CheckOnly) {
    Write-Host "All diagram files passed syntax validation." -ForegroundColor Green
    exit 0
}

if ($Format -eq "all" -or $Format -eq "svg") {
    New-Item -ItemType Directory -Force -Path $SvgOutDir | Out-Null
    Write-Host "Rendering SVG diagrams to $SvgOutDir..." -ForegroundColor Cyan
    & $JavaExe $LimitSize -jar $PlantUmlJar -tsvg -o "..\output\svg" $PumlFiles
    if ($LASTEXITCODE -ne 0) {
        throw "SVG rendering failed (exit code $LASTEXITCODE)."
    }
}

if ($Format -eq "all" -or $Format -eq "png") {
    New-Item -ItemType Directory -Force -Path $PngOutDir | Out-Null
    Write-Host "Rendering PNG diagrams ($Dpi DPI) to $PngOutDir..." -ForegroundColor Cyan
    & $JavaExe $LimitSize -jar $PlantUmlJar -tpng "-Sdpi=$Dpi" -o "..\output\png" $PumlFiles
    if ($LASTEXITCODE -ne 0) {
        throw "PNG rendering failed (exit code $LASTEXITCODE)."
    }
}

Write-Host "Done! Generated diagrams:" -ForegroundColor Green
if ($Format -eq "all" -or $Format -eq "svg") {
    Write-Host "  SVG: $SvgOutDir"
}
if ($Format -eq "all" -or $Format -eq "png") {
    Write-Host "  PNG: $PngOutDir"
}
