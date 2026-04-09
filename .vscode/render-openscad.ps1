param(
    [Parameter(Mandatory = $true)]
    [string]$InputFile,

    [Parameter(Mandatory = $true)]
    [string]$OutputFile
)

$ErrorActionPreference = 'Stop'

function Find-OpenScad {
    $candidates = @()
    $pathCommand = Get-Command openscad -ErrorAction SilentlyContinue

    if ($pathCommand) {
        $candidates += $pathCommand.Source
    }

    $candidates += @(
        "$Env:ProgramFiles\OpenSCAD\openscad.exe",
        "$Env:ProgramFiles\OpenSCAD (Nightly)\openscad.exe",
        "$Env:LocalAppData\Programs\OpenSCAD\openscad.exe"
    )

    foreach ($candidate in ($candidates | Select-Object -Unique)) {
        if ($candidate -and (Test-Path $candidate)) {
            return $candidate
        }
    }

    throw 'OpenSCAD CLI not found. Install OpenSCAD and add openscad.exe to PATH, or install it in a standard Windows location.'
}

$workspaceRoot = (Get-Location).Path
$inputPath = [System.IO.Path]::GetFullPath((Join-Path $workspaceRoot $InputFile))
$outputPath = [System.IO.Path]::GetFullPath((Join-Path $workspaceRoot $OutputFile))

if (-not (Test-Path $inputPath)) {
    throw "Input SCAD file not found: $inputPath"
}

$outputDirectory = Split-Path -Path $outputPath -Parent
if ($outputDirectory -and -not (Test-Path $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory | Out-Null
}

$openScad = Find-OpenScad
& $openScad --hardwarnings -o $outputPath $inputPath

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}