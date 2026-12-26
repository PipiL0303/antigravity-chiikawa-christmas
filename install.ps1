# One-click installer for Chiikawa Christmas Antigravity theme (Windows)
$ErrorActionPreference = 'Stop'
$repoUrl = 'https://github.com/PipiL0303/antigravity-chiikawa-christmas/archive/refs/heads/main.zip'
$target = Join-Path $env:USERPROFILE '.gemini\config\plugins\chiikawa-christmas'
$scriptDir = if ($MyInvocation.MyCommand.Path) { Split-Path -Parent $MyInvocation.MyCommand.Path } else { '' }

if ($scriptDir -and (Test-Path (Join-Path $scriptDir 'plugin.json')) -and (Test-Path (Join-Path $scriptDir 'themes\chiikawa-xmas.json'))) {
  if (Test-Path $target) { Remove-Item -Recurse -Force $target }
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Copy-Item (Join-Path $scriptDir 'plugin.json') $target
  Copy-Item -Recurse (Join-Path $scriptDir 'themes') $target
  Copy-Item -Recurse (Join-Path $scriptDir 'assets') $target
} else {
  $tmpZip = Join-Path $env:TEMP 'chiikawa-christmas-main.zip'
  $tmpDir = Join-Path $env:TEMP 'chiikawa-christmas-extract'
  if (Test-Path $tmpZip) { Remove-Item -Force $tmpZip }
  if (Test-Path $tmpDir) { Remove-Item -Recurse -Force $tmpDir }
  Write-Host '[1/2] Downloading Chiikawa Christmas theme from GitHub...' -ForegroundColor Cyan
  Invoke-WebRequest -Uri $repoUrl -OutFile $tmpZip -UseBasicParsing
  Expand-Archive -Path $tmpZip -DestinationPath $tmpDir -Force
  $root = Join-Path $tmpDir 'antigravity-chiikawa-christmas-main'
  Write-Host '[2/2] Installing plugin...' -ForegroundColor Cyan
  if (Test-Path $target) { Remove-Item -Recurse -Force $target }
  New-Item -ItemType Directory -Force -Path $target | Out-Null
  Copy-Item (Join-Path $root 'plugin.json') $target
  Copy-Item -Recurse (Join-Path $root 'themes') $target
  Copy-Item -Recurse (Join-Path $root 'assets') $target
  Remove-Item -Force $tmpZip -ErrorAction SilentlyContinue
  Remove-Item -Recurse -Force $tmpDir -ErrorAction SilentlyContinue
}

Write-Host "Installed Chiikawa Christmas -> $target" -ForegroundColor Green
Write-Host 'Open in Antigravity: customization://chiikawa-christmas' -ForegroundColor Cyan
