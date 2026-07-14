@echo off
setlocal
title Nexet 1.1 - Crear portable
cd /d "%~dp0"

if exist package-lock.json (
  call npm ci
) else (
  call npm install
)
if errorlevel 1 goto :error

call npm run prepare:binaries
if errorlevel 1 goto :error

call npm run build:portable
if errorlevel 1 goto :error

start "" "%CD%\dist"
exit /b 0

:error
echo [ERROR] No se pudo crear la version portable.
pause
exit /b 1
