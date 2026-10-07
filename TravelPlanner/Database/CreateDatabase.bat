@echo off
REM ============================================================
REM  Travel Planner - Database Setup
REM  Double-click this file to create the database.
REM ============================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0CreateDatabase.ps1"
echo.
pause
