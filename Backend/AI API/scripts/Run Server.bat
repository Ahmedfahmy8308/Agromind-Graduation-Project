@echo off
title Agromind AI API - Server
echo ============================================
echo   Agromind AI API - Server
echo ============================================
echo.

:: Navigate to AI API root (parent of scripts/)
cd /d "%~dp0.."

:: Check if .venv exists
if not exist ".venv" (
    echo [ERROR] Virtual environment not found.
    echo         Run "scripts\Setup Environment.bat" first.
    echo.
    pause
    exit /b 1
)

:: Activate the virtual environment
call .venv\Scripts\activate.bat
if %errorlevel% neq 0 (
    echo [ERROR] Failed to activate virtual environment.
    pause
    exit /b 1
)
echo [OK]   Virtual environment activated.
echo.

:: Check if requirements are installed
python -c "import fastapi" >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] Dependencies missing. Installing...
    pip install -r requirements.txt --no-cache-dir --quiet
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to install dependencies.
        pause
        exit /b 1
    )
    echo [OK]   Dependencies installed.
    echo.
)

call :OpenSwagger "http://localhost:5005/docs"

:: Run the server
echo [INFO] Starting Agromind AI API on http://localhost:5005
echo [INFO] Docs available at http://localhost:5005/docs
echo [INFO] Press Ctrl+C to stop the server.
echo.
python run.py
pause

:OpenSwagger
set "URL=%~1"
where chrome >nul 2>&1
if %errorlevel%==0 (
    start "" chrome "%URL%"
) else (
    start "" "%URL%"
)
goto :eof
