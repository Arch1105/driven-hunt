<# Publishes a new version: tools\release.ps1 -Version 1.3.0 -Notes "What changed"
   Everyone's game then offers it under Check for updates. #>
param([Parameter(Mandatory = $true)][ValidatePattern('^\d+\.\d+\.\d+$')][string]$Version, [string]$Notes = "Driven Hunt $Version")
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root
$godot = Join-Path (Split-Path $root) "bash royale\tools\godot\Godot_v4.7.1-stable_win64_console.exe"
$out = Join-Path $root "build\windows"
$zip = Join-Path $root "build\DrivenHunt-Windows.zip"
if (-not (Select-String -Path (Join-Path $root "scripts\Changes.gd") -SimpleMatch "[`"$Version`"," -Quiet)) { throw "Add $Version to scripts\Changes.gd first, so it is in the change log" }
if (git tag -l "v$Version") { throw "v$Version is already released" }

$utf8 = New-Object Text.UTF8Encoding $false
$file = Join-Path $root "project.godot"
$text = [IO.File]::ReadAllText($file)
[IO.File]::WriteAllText($file, ($text -replace 'config/version="[^"]*"', "config/version=`"$Version`""), $utf8)

if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory -Force "$out\bin" | Out-Null
& $godot --headless --path $root --export-release Windows "$out\Driven Hunt.exe" | Out-Null
if ($LASTEXITCODE -ne 0 -or -not (Test-Path "$out\Driven Hunt.exe")) { throw "The build failed" }
Copy-Item "$root\bin\NvdaBridge.exe", "$root\bin\nvdaControllerClient64.dll" "$out\bin\"
Copy-Item "$root\SOUND CREDITS.txt" $out
Compress-Archive -Path "$out\*" -DestinationPath $zip -Force

git add -A
if (git diff --cached --name-only) { git commit -q -m "Release v$Version" -m "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" }
if ($LASTEXITCODE -ne 0) { throw "commit failed" }
git tag "v$Version"
$ErrorActionPreference = "Continue"     # git reports progress as errors
git push -q origin main "v$Version"
if ($LASTEXITCODE -ne 0) { throw "push failed" }
gh release create "v$Version" $zip --title "Driven Hunt $Version" --notes $Notes
if ($LASTEXITCODE -ne 0) { throw "release failed" }
"Released v$Version"
