@echo off
setlocal
title Nexet 1.1 - Crear ejecutables
cd /d "%~dp0"

echo.
echo ========================================
echo   NEXET 1.1 - COMPILACION DE WINDOWS
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js no esta instalado o no esta en PATH.
  pause
  exit /b 1
)

echo [1/5] Instalando dependencias exactas...
if exist package-lock.json (
  call npm ci
) else (
  call npm install
)
if errorlevel 1 goto :error

echo.
echo [2/5] Preparando yt-dlp, FFmpeg y FFprobe...
call npm run prepare:binaries
if errorlevel 1 goto :error

echo.
echo [3/5] Ejecutando pruebas y auditoria...
call npm run release:check
if errorlevel 1 goto :error

echo.
echo [4/5] Creando instalador y version portable...
call npx electron-builder --win nsis portable
if errorlevel 1 goto :error

echo.
echo [5/5] Generando hashes SHA-256...
call node scripts\post-build-check.js
if errorlevel 1 goto :error

echo.
echo ========================================
echo   COMPILACION TERMINADA
echo ========================================
echo.
echo Los archivos estan en:
echo %CD%\dist
echo.
start "" "%CD%\dist"
pause
exit /b 0

:error
echo.
echo [ERROR] La compilacion se detuvo. Revisa el mensaje anterior.
pause
exit /b 1
