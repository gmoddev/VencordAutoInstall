# Auto-install Vencord using bundled CLI // Not_Lowest
# Run with: powershell -ExecutionPolicy Bypass -File InstallVencord.ps1

$ExePath = Join-Path $PSScriptRoot "VencordInstallerCli.exe"

if (-not (Test-Path $ExePath)) {
    Write-Host "VencordInstallerCli.exe not found!" -ForegroundColor Red
    exit 1
}

Write-Host "Installing Vencord..." -ForegroundColor Cyan

& $ExePath --install --branch stable
$ExitCode = $LASTEXITCODE

if ($ExitCode -ne 0) {
    Write-Host "Vencord install failed (Exit Code $ExitCode)" -ForegroundColor Red
    exit 1
}

Write-Host "Vencord installed successfully!" -ForegroundColor Green
exit 0
