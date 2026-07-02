@echo off
title Agromind AI API - Environment Setup
echo ============================================
echo   Agromind AI API - Environment Setup
echo ============================================
echo.

:: Navigate to AI API root (parent of scripts/)
cd /d "%~dp0.."

:: ── Enable Windows Long Path Support ─────────
:: TensorFlow and other large packages need long path support
echo [INFO] Checking Windows Long Path support...
reg query "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled 2>nul | find "0x1" >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] Long paths are NOT enabled. Attempting to enable...
    echo         (requires Administrator privileges)
    reg add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v LongPathsEnabled /t REG_DWORD /d 1 /f >nul 2>&1
    if %errorlevel% neq 0 (
        echo [WARN] Could not enable long paths automatically.
        echo         Please run this script as Administrator, or enable manually:
        echo         1. Open Registry Editor (regedit)
        echo         2. Go to HKLM\SYSTEM\CurrentControlSet\Control\FileSystem
        echo         3. Set LongPathsEnabled to 1
        echo         4. Restart your PC
        echo.
    ) else (
        echo [OK]   Long paths enabled. A PC restart may be needed.
        echo.
    )
) else (
    echo [OK]   Long paths already enabled.
)
echo.

:: Check if Python is installed
where python >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not in PATH.
    echo         Please install Python 3.10+ and try again.
    pause
    exit /b 1
)

:: Show Python version
echo [INFO] Found Python:
python --version
echo.

:: Create .venv if it doesn't exist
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
    echo [OK]   Virtual environment created.
)
echo.

:: Activate the virtual environment
echo [INFO] Activating virtual environment...
call .venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo [ERROR] Failed to activate virtual environment.
    pause
    exit /b 1
)
echo [OK]   Virtual environment activated.
echo.

:: Upgrade pip
echo [INFO] Upgrading pip...
python -m pip install --upgrade pip --quiet
echo [OK]   pip upgraded.
echo.

:: Check and install requirements
echo [INFO] Checking and installing required packages...
echo         (this may take a few minutes on first run)
echo.
pip install -r requirements.txt --no-cache-dir
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Some packages failed to install.
    echo         If you see a long-path error, restart your PC
    echo         (long paths were enabled) and run this again.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Setup complete!
echo ============================================
echo.
echo   To run the AI API server:
echo     Double-click "scripts\Run Server.bat"
echo.
echo   Or manually:
echo     .venv\Scripts\activate
echo     python run.py
echo.
pause
