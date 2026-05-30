@echo off
title 3D Car Racing Game Launcher
echo ==================================================
echo         3D Car Racing Game Launcher
echo ==================================================
echo.

echo [Launcher] Starting local server using Windows PowerShell...
echo [Launcher] This will automatically find a free port and open your default browser.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"

echo.
exit
