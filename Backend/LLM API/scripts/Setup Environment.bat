@echo off
title Agromind LLM API - Environment Setup
echo ============================================
echo   Agromind LLM API - Environment Setup
echo ============================================
echo.

cd /d "%~dp0.."

:: ── Enable Windows Long Path Support ─────────
echo [INFO] Checking Windows Long Path support...
reg query "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled 2>nul | find "0x1" >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] Long paths are NOT enabled. Attempting to enable...
    echo         (requires Administrator privileges)
    reg add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled /t REG_DWORD /d 1 /f >nul 2>&1
    if %errorlevel% neq 0 (
        echo [WARN] Could not enable long paths automatically.
        echo         Please run this script as Administrator, or enable manually.
        echo.
    ) else (
        echo [OK]   Long paths enabled. A PC restart may be needed.
        echo.
    )
) else (
    echo [OK]   Long paths already enabled.
    echo.
)

where python >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not in PATH.
    pause
    exit /b 1
)

if exist ".venv" (
    echo [INFO] Virtual environment already exists.
) else (
    echo [INFO] Creating virtual environment...
    python -m venv .venv
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to create virtual environment.
        pause
        exit /b 1
    )
)

echo [INFO] Activating virtual environment...
call .venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo [ERROR] Failed to activate virtual environment.
    pause
    exit /b 1
)

echo [INFO] Upgrading pip...
python -m pip install --upgrade pip --quiet

echo [INFO] Installing requirements...
pip install -r requirements.txt --no-cache-dir
if %errorlevel% neq 0 (
    echo [ERROR] Dependency installation failed.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Setup complete!
echo ============================================
echo.
echo   To run the LLM API server:
echo     Double-click "scripts\Run Server.bat"
echo.
echo   Or manually:
echo     .venv\Scripts\activate
echo     python run.py
echo.
pause