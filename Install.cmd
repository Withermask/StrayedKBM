@echo off
if not exist "%~dp0files\run.ps1" (
  echo Extract the whole zip first, then run Install again.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files\run.ps1" install
