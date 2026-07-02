@echo off
title Agromind LLM API - Server
echo ============================================
echo   Agromind LLM API - Server
echo ============================================
echo.

cd /d "%~dp0.."

if not exist ".venv" (
    echo [WARN] Virtual environment not found. Running setup first...
    call "%~dp0Setup Environment.bat"
    if not exist ".venv" (
        echo [ERROR] Virtual environment still not found after setup.
        pause
        exit /b 1
    )
)

call .venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo [ERROR] Failed to activate virtual environment.
    pause
    exit /b 1
)

python -c "import fastapi, pydantic_settings" >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] Dependencies missing. Installing...
    call "%~dp0Setup Environment.bat"
    python -c "import fastapi, pydantic_settings" >nul 2>&1
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to install dependencies.
        pause
        exit /b 1
    )
)

echo [INFO] Starting Agromind LLM API on http://localhost:5010
echo [INFO] Docs available at http://localhost:5010/docs
echo [INFO] Press Ctrl+C to stop the server.
echo.
python run.py
pause