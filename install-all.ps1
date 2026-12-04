$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

foreach ($plugin in @("ai-ml", "frontend-design", "coding-engineering", "superpowers", "gsd-project-workflow")) {
    $path = Join-Path $root $plugin
    Write-Host "Installing plugin: $plugin ..."
    agy plugin install $path
}

Write-Host "`nAll 5 Antigravity skill plugins installed. Start a new agy session to load them."
