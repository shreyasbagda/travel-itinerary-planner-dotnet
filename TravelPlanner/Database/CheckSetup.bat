@echo off
REM ============================================================
REM  Travel Planner - Setup Checker
REM  Double-click this file to find out why the .mdf is missing.
REM ============================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0CheckSetup.ps1"
echo.
pause
