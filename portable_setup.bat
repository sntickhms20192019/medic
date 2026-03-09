@echo off
setlocal
set ROOT=%~dp0
set VENV=%ROOT%\.venv_portable
set PYTHON=%VENV%\Scripts\python.exe

echo [1/5] Ensuring Python venv at %VENV%
if not exist "%VENV%" (
    python -m venv "%VENV%"
)
"%PYTHON%" -m pip install --upgrade pip
"%PYTHON%" -m pip install -r "%ROOT%\backend\requirements.txt"

echo [2/5] Backend ready

set FRONTEND_DIR=%ROOT%\frontend
if "%1"=="--skip-frontend" goto skip_frontend

echo [3/5] Installing frontend deps
pushd "%FRONTEND_DIR%"
npm install
echo [4/5] Building frontend (vite)
npm run build
popd

:skip_frontend
echo [5/5] Writing start scripts
(
    echo @echo off
    echo cd /d %%~dp0
    echo call .venv_portable\Scripts\python.exe -m uvicorn MedicalStoreSystem.backend.main:app --host 0.0.0.0 --port 8001 --reload
) > "%ROOT%\start_backend.cmd"
(
    echo @echo off
    echo cd /d %%~dp0\MedicalStoreSystem\frontend
    echo call ..\..\.venv_portable\Scripts\npm.cmd run preview -- --host --port 4173
) > "%ROOT%\start_frontend.cmd"

echo Done. Run start_backend.cmd then start_frontend.cmd
endlocal
