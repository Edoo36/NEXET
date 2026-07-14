@echo off
setlocal
cd /d "%~dp0"
title Nexet - Preparar binarios

echo ==========================================
echo       PREPARANDO BINARIOS DE NEXET
echo ==========================================
echo.

call node scripts\prepare-binaries.js
if errorlevel 1 goto :error

echo.
echo [OK] Binarios preparados y verificados.
pause
exit /b 0

:error
echo.
echo [ERROR] No se pudieron preparar los binarios.
pause
exit /b 1
