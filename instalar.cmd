@echo off
cd /d "%~dp0"
echo Instalando dependencias...
npm install
if errorlevel 1 (
  echo.
  echo La instalacion fallo.
  pause
  exit /b 1
)
echo.
echo Instalacion terminada.
echo Ahora ejecuta iniciar.cmd
pause
