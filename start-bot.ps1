$ErrorActionPreference = "Stop"

$projectDir = "d:\Trae CN\mota\weixin-bot\examples\nodejs"
$checkPort = 3000

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::InputEncoding = [System.Text.Encoding]::UTF8

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "WeChat Bot Launcher" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

Set-Location $projectDir

Write-Host "[Step 1] Checking if port $checkPort is occupied..." -ForegroundColor Yellow
$processes = Get-NetTCPConnection -LocalPort $checkPort -ErrorAction SilentlyContinue
if ($processes) {
    foreach ($proc in $processes) {
        $pid = $proc.OwningProcess
        Write-Host "Found process PID $pid using port $checkPort" -ForegroundColor Red
        Write-Host "Killing process..." -ForegroundColor Yellow
        try {
            Stop-Process -Id $pid -Force -ErrorAction Stop
            Write-Host "Successfully killed process $pid" -ForegroundColor Green
        } catch {
            Write-Host "Failed to kill process $pid : $_" -ForegroundColor Red
        }
    }
} else {
    Write-Host "Port $checkPort is not occupied" -ForegroundColor Green
}

Write-Host ""

Write-Host "[Step 2] Installing dependencies if needed..." -ForegroundColor Yellow
if (-not (Test-Path "node_modules")) {
    Write-Host "Installing npm dependencies..." -ForegroundColor Cyan
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to install dependencies" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
} else {
    Write-Host "Dependencies already installed" -ForegroundColor Green
}

Write-Host ""
Write-Host "[Step 3] Starting WeChat Bot..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Note: A QR code will be displayed. Scan it with WeChat to login." -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop the bot." -ForegroundColor Cyan
Write-Host ""

npx tsx echo-bot.ts

Write-Host ""
Write-Host "Bot stopped." -ForegroundColor Cyan
Read-Host "Press Enter to exit"