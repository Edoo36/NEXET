# Crear el ejecutable de Nexet 1.1

## Método sencillo

Haz doble clic en:

```text
CREAR_EJECUTABLES.cmd
```

El proceso:

1. Instala las dependencias.
2. Ejecuta las pruebas de sintaxis, humo y seguridad.
3. Crea el instalador NSIS.
4. Crea la versión portable.
5. Genera `SHA256SUMS.txt`.
6. Abre automáticamente la carpeta `dist`.

## Archivos esperados

```text
dist/
├── Nexet-Setup-1.1.0-x64.exe
├── Nexet-Portable-1.1.0-x64.exe
└── SHA256SUMS.txt
```

## Desde CMD

```cmd
cd /d "C:\ruta\a\Nexet v1.1"
npm install
npm run build:windows
```

## Instalador solamente

```cmd
npm run build:installer
```

## Portable solamente

```cmd
npm run build:portable
```

## Nota sobre Windows SmartScreen

Sin un certificado de firma de código, Windows puede mostrar “Editor desconocido”. Eso no significa automáticamente que Nexet tenga malware. Para distribución pública profesional, firma el instalador y el ejecutable con un certificado válido.
