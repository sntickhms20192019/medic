@echo off
cd /d %~dp0\frontend
call ..\\.venv_portable\\Scripts\\npm.cmd run preview -- --host --port 4173

