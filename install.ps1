# Install DeepSeek Math Prover (skill + agent preset) into $DSH_HOME
$ErrorActionPreference = "Stop"

$DSH_HOME = if ($env:DSH_HOME) { $env:DSH_HOME } else { Join-Path $HOME ".dsh" }
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

$skillsDest = Join-Path $DSH_HOME "skills"
$presetsDest = Join-Path $DSH_HOME ".agent-presets"

New-Item -ItemType Directory -Force -Path $skillsDest, $presetsDest | Out-Null

Copy-Item (Join-Path $root "skills\*") $skillsDest -Recurse -Force
Copy-Item (Join-Path $root "agent-presets\*") $presetsDest -Recurse -Force

Write-Host ""
Write-Host "Installed to: $DSH_HOME"
Write-Host "  - skill:   $skillsDest\math-proof-protocol"
Write-Host "  - preset:  $presetsDest\math-pro"
Write-Host ""
Write-Host "Next: start DeepSeek Harness, create a session, and pick the 'math-pro' preset."
