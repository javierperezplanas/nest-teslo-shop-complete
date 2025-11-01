@echo off
setlocal enabledelayedexpansion
set IMAGE=postgres:14.3
set RETRIES=10
set COUNT=1

:loop
echo Intento !COUNT! de descargar %IMAGE%
docker pull %IMAGE%
if %ERRORLEVEL%==0 (
  echo Descarga completada correctamente.
  exit /b 0
)
set /a COUNT+=1
if !COUNT! LEQ %RETRIES% (
  echo Error, reintentando en 10 segundos...
  timeout /t 10 /nobreak >nul
  goto loop
)
echo Error: se agotaron los intentos.
exit /b 1
