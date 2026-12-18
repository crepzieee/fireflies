@echo off
title Fireflies (keep this window open)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
echo.
echo Fireflies stopped.
pause
