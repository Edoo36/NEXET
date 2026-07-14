@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo       CREANDO INSTALADOR DE NEXET
echo ==========================================
echo.

if not exist node_modules (
  echo Instalando dependencias bloqueadas...
  if exist package-lock.json (
    call npm ci
  ) else (
    call npm install
  )
  if errorlevel 1 goto error
)

call npm run release:check
if errorlevel 1 goto error

echo.
echo Generando instalador y portable...
call npm run dist
if errorlevel 1 goto error

echo.
echo LISTO. Revisa la carpeta dist.
echo.
echo Antes de compartir:
echo 1. Firma el instalador con un certificado de firma de codigo.
echo 2. Verifica la firma con SignTool.
echo 3. Escanealo en una maquina limpia.
pause
exit /b 0

:error
echo.
echo Ocurrio un error. No se genero una version publicable.
pause
exit /b 1
