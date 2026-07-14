@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo       VALIDACION SEGURA DE NEXET
echo ==========================================
echo.

call npm run release:check
if errorlevel 1 goto error

echo.
echo [OK] Codigo, configuracion e integridad correctos.
echo.
echo IMPORTANTE:
echo La validacion tecnica no reemplaza la firma digital.
echo Para evitar "Editor desconocido", firma el instalador.
pause
exit /b 0

:error
echo.
echo [ERROR] La version no esta lista para publicarse.
pause
exit /b 1
