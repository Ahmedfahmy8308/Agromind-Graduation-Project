@echo off
title Agromind Core API - Server
echo ============================================
echo   Agromind Core API - Server
echo ============================================
echo.

:: Navigate to Core API root (parent of scripts/)
cd /d "%~dp0.."

if not exist "Agromind Core API.csproj" (
    echo [ERROR] Agromind Core API project not found in %CD%.
    echo         Make sure this file is inside the "Backend\Core API\scripts" folder.
    echo.
    pause
    exit /b 1
)

call :OpenSwagger "http://localhost:5000/swagger"
echo [INFO] Starting Agromind Core API on http://localhost:5000
echo [INFO] Swagger available at http://localhost:5000/swagger
echo [INFO] Press Ctrl+C to stop the server.
echo.
dotnet run --project "Agromind Core API.csproj"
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