# build.ps1 [-Install] [-Source <file.cpp>] [-GameBin <folder>]
# Compiles the live test module (module.cpp, or another source with the same two exports) into
# renodx-engine-live.dll: one file, a few seconds. With -Install the result is put next to the game's exe, where a
# development build of the add-on picks it up within a second, while the game runs.
param(
  [switch]$Install,
  [string]$Source = (Join-Path $PSScriptRoot 'module.cpp'),
  [string]$GameBin = 'C:\Program Files (x86)\Steam\steamapps\common\Crimson Desert\bin64'
)

$ErrorActionPreference = 'Stop'
[System.Diagnostics.Process]::GetCurrentProcess().PriorityClass = 'Idle'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..\..\..')).Path
$out = Join-Path $repo 'build.ninja-x64\engine-live'
New-Item -ItemType Directory -Force -Path $out | Out-Null

$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$vs = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
if (-not $vs) { throw 'No Visual C++ build tools found.' }
$vcvars = Join-Path $vs 'VC\Auxiliary\Build\vcvars64.bat'
$dll = Join-Path $out 'renodx-engine-live.dll'
$cl = 'cl /nologo /LD /std:c++20 /EHsc /O1 /MT /W3 /DNOMINMAX /external:W0 /external:I "{0}" "{1}" /Fo"{2}\\" /Fe"{3}" /link /NOLOGO /INCREMENTAL:NO' -f `
  (Join-Path $repo 'external\reshade'), $Source, $out, $dll
cmd /c "`"$vcvars`" >nul && $cl"
if ($LASTEXITCODE -ne 0) { throw "The module did not compile (exit $LASTEXITCODE)." }
"built $dll ($((Get-Item $dll).Length) bytes)"

if ($Install) {
  # Written under another name first and then renamed, so the add-on never sees half a file.
  $target = Join-Path $GameBin 'renodx-engine-live.dll'
  Copy-Item $dll "$target.new" -Force
  Move-Item "$target.new" $target -Force
  "sent to $target"
}
