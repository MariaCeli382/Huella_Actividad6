@echo off
cd /d "%~dp0"
set "gitbash=%ProgramFiles%\Git\bin\bash.exe"
if not exist "%gitbash%" set "gitbash=%LocalAppData%\Programs\Git\bin\bash.exe"
if not exist "%gitbash%" (
  echo Abre Git Bash en esta carpeta y ejecuta bash publicar6.sh
  pause
  exit /b 1
)
"%gitbash%" ".\publicar6.sh"
if errorlevel 1 (
  echo Guarda una captura del error para poder revisarlo.
  pause
)
