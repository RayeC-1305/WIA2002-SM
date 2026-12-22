<#
.SYNOPSIS
    Validates and renders all PlantUML diagrams recursively under ./diagrams
    to mirrored folders inside ./output/svg and ./output/png.

.DESCRIPTION
    Automatically locates Java and downloads PlantUML v1.2025.2 into ./tools/plantuml.jar
    if not already present. Supports filtering by subfolder or checking syntax only.

.EXAMPLE
    .\render.ps1
    .\render.ps1 -CheckOnly
    .\render.ps1 -Format svg
    .\render.ps1 -Folder 04_sequence
#>
param(
    [ValidateSet("all", "svg", "png")]
    [string]$Format = "all",
    [int]$Dpi = 220,
    [string]$Folder = "",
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

$SearchRoot = if ($Folder) { Join-Path $DiagramsDir $Folder } else { $DiagramsDir }
if (-not (Test-Path $SearchRoot)) {
    throw "Diagram path not found: $SearchRoot"
}

$Groups = @(Get-ChildItem -Path $SearchRoot -Filter "*.puml" -Recurse |
    Group-Object { $_.DirectoryName } |
    Sort-Object Name)

if (-not $Groups -or $Groups.Count -eq 0) {
    throw "No .puml files found under $SearchRoot"
}

$TotalFiles = ($Groups | ForEach-Object { $_.Count } | Measure-Object -Sum).Sum
$LimitSize = "-DPLANTUML_LIMIT_SIZE=16384"

Write-Host "Checking PlantUML syntax for $TotalFiles diagram(s) across $($Groups.Count) folder(s)..." -ForegroundColor Cyan
foreach ($Grp in $Groups) {
    $Rel = $Grp.Name.Substring($DiagramsDir.Length).TrimStart('\')
    $Wildcard = Join-Path $Grp.Name "*.puml"
    & $JavaExe $LimitSize -jar $PlantUmlJar -checkonly $Wildcard
    if ($LASTEXITCODE -ne 0) {
        throw "PlantUML syntax check failed in '$Rel' (exit code $LASTEXITCODE)."
    }
    Write-Host "  [OK] $Rel ($($Grp.Count) file(s))" -ForegroundColor DarkGreen
}

if ($CheckOnly) {
    Write-Host "All $TotalFiles diagram(s) passed syntax validation." -ForegroundColor Green
    exit 0
}

foreach ($Grp in $Groups) {
    $Rel = $Grp.Name.Substring($DiagramsDir.Length).TrimStart('\')
    $Wildcard = Join-Path $Grp.Name "*.puml"

    if ($Format -eq "all" -or $Format -eq "svg") {
        $TargetSvg = if ($Rel) { Join-Path $SvgOutDir $Rel } else { $SvgOutDir }
        New-Item -ItemType Directory -Force -Path $TargetSvg | Out-Null
        Write-Host "Rendering SVG -> output\svg\$Rel ($($Grp.Count) file(s))..." -ForegroundColor Cyan
        & $JavaExe $LimitSize -jar $PlantUmlJar -tsvg -o $TargetSvg $Wildcard
        if ($LASTEXITCODE -ne 0) {
            throw "SVG rendering failed in '$Rel' (exit code $LASTEXITCODE)."
        }
    }

    if ($Format -eq "all" -or $Format -eq "png") {
        $TargetPng = if ($Rel) { Join-Path $PngOutDir $Rel } else { $PngOutDir }
        New-Item -ItemType Directory -Force -Path $TargetPng | Out-Null
        Write-Host "Rendering PNG ($Dpi DPI) -> output\png\$Rel ($($Grp.Count) file(s))..." -ForegroundColor Cyan
        & $JavaExe $LimitSize -jar $PlantUmlJar -tpng "-Sdpi=$Dpi" -o $TargetPng $Wildcard
        if ($LASTEXITCODE -ne 0) {
            throw "PNG rendering failed in '$Rel' (exit code $LASTEXITCODE)."
        }
    }
}

Write-Host "Done! Rendered $TotalFiles diagram(s):" -ForegroundColor Green
if ($Format -eq "all" -or $Format -eq "svg") {
    Write-Host "  SVG: $SvgOutDir"
}
if ($Format -eq "all" -or $Format -eq "png") {
    Write-Host "  PNG: $PngOutDir"
}
