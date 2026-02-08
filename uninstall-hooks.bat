@echo off
title Commit Hook Uninstaller
echo.
echo ============================================
echo    Git Commit Message Hook Uninstaller
echo ============================================
echo.

REM Check if Python is available
python --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Python is not installed or not in PATH!
    echo Please install Python 3.6+ from https://www.python.org/downloads/
    echo.
    pause
    exit /b 1
)

REM Check if .pyz file exists
if not exist "%~dp0hook-installer.pyz" (
    echo [ERROR] hook-installer.pyz not found!
    echo Please ensure hook-installer.pyz is in the same folder as this script.
    echo.
    pause
    exit /b 1
)

REM Run the uninstaller
python "%~dp0hook-installer.pyz" --config "%~dp0config.json" --uninstall

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ============================================
    echo    [SUCCESS] Hooks uninstalled successfully!
    echo ============================================
) else (
    echo.
    echo ============================================
    echo    [ERROR] Uninstallation failed.
    echo    Check the output above for details.
    echo ============================================
)

echo.
echo Press any key to close...
pause >nul
