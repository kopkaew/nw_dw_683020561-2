@echo off
setlocal

cd /d "%~dp0.."
set "PYTHONUTF8=1"

if not exist ".venv\Scripts\dbt.exe" (
    echo .venv not found. Run:
    echo py -3.12 -m venv .venv
    echo .\.venv\Scripts\python.exe -m pip install -r requirements.txt
    exit /b 1
)

if "%~1"=="" (
    ".venv\Scripts\dbt.exe" build --profiles-dir "%CD%"
) else (
    ".venv\Scripts\dbt.exe" %* --profiles-dir "%CD%"
)
