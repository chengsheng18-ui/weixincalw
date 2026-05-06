@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "PROJECT_DIR=d:\Trae CN\mota\weixin-bot\examples\nodejs"
set "CHECK_PORT=3000"

echo ============================================
echo WeChat Bot Launcher
echo ============================================
echo.

cd /d "%PROJECT_DIR%"

echo [Step 1] Checking if port %CHECK_PORT% is occupied...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :%CHECK_PORT%') do (
    echo Found process PID %%a using port %CHECK_PORT%
    echo Killing process...
    taskkill /f /pid %%a
    if !errorlevel! equ 0 (
        echo Successfully killed process %%a
    ) else (
        echo Failed to kill process %%a
    )
)

echo.

echo [Step 2] Installing dependencies if needed...
if not exist "node_modules" (
    npm install
    if !errorlevel! neq 0 (
        echo ERROR: Failed to install dependencies
        pause
        exit /b 1
    )
)

echo.
echo [Step 3] Starting WeChat Bot...
echo.
echo Note: A QR code will be displayed. Scan it with WeChat to login.
echo Press Ctrl+C to stop the bot.
echo.

npx tsx echo-bot.ts

echo.
echo Bot stopped.
pause