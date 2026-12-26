@echo off
cd /d "%~dp0.."
if exist ".venv\Scripts\python.exe" (
  ".venv\Scripts\python.exe" -B -X utf8 tools\arena_editor.py
) else (
  python -B -X utf8 tools\arena_editor.py
)
if errorlevel 1 pause
