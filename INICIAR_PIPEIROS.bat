@echo off
chcp 65001 >nul
cd /d "%~dp0"
where py >nul 2>nul
if not errorlevel 1 (
  start "Pipeiros HTTP" cmd /k "py -m http.server 8088"
  timeout /t 2 /nobreak >nul
  start "" "http://localhost:8088/"
  exit /b
)
where python >nul 2>nul
if not errorlevel 1 (
  start "Pipeiros HTTP" cmd /k "python -m http.server 8088"
  timeout /t 2 /nobreak >nul
  start "" "http://localhost:8088/"
  exit /b
)
echo Python 3 nao foi encontrado.
echo Instale Python 3 e execute este arquivo novamente.
echo Ou abra um terminal nesta pasta e execute: python -m http.server 8088
pause
