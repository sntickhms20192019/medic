@echo off
cd /d %~dp0
call .venv_portable\Scripts\python.exe -m uvicorn MedicalStoreSystem.backend.main:app --host 0.0.0.0 --port 8001 --reload

