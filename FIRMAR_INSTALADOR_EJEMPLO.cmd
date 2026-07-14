@echo off
setlocal

REM EJEMPLO. No guardes contrasenas ni certificados dentro del proyecto.
REM Requiere SignTool del Windows SDK y un certificado valido.
REM Configura estas variables en tu equipo antes de ejecutar:
REM   CSC_LINK=C:\ruta\certificado.pfx
REM   CSC_KEY_PASSWORD=tu_contrasena

if "%CSC_LINK%"=="" (
  echo Falta CSC_LINK.
  exit /b 1
)

if "%CSC_KEY_PASSWORD%"=="" (
  echo Falta CSC_KEY_PASSWORD.
  exit /b 1
)

echo Electron Builder usara CSC_LINK y CSC_KEY_PASSWORD al ejecutar:
echo npm run dist
echo.
echo Verifica despues:
echo signtool verify /pa /all /v "dist\Nexet-*.exe"
pause
