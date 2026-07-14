# Seguridad de Nexet

## Controles incluidos en v6.5.0

- `contextIsolation: true`.
- `nodeIntegration: false`.
- sandbox de Chromium activado.
- webviews bloqueadas.
- ventanas emergentes y navegación externa bloqueadas.
- permisos web denegados por defecto.
- Content Security Policy aplicada desde el proceso principal.
- IPC aceptado únicamente desde el archivo local del renderer.
- API del preload congelada y limitada.
- validación de URLs HTTP/HTTPS.
- bloqueo básico de direcciones locales y privadas en vistas previas.
- validación y límites para búsquedas, calidades e identificadores.
- apertura de carpetas restringida a ubicaciones autorizadas.
- URLs `file:` restringidas a medios registrados.
- configuración y biblioteca guardadas de forma atómica.
- copias de archivos corruptos antes de recuperar valores predeterminados.
- ejecución de FFmpeg y yt-dlp sin `shell: true`.
- instalación por usuario y sin permisos de administrador.
- manifiesto SHA-256 para binarios incluidos.

## Firma y reputación

Estos controles reducen riesgos y falsos positivos, pero **no garantizan** que Windows deje de mostrar SmartScreen.

Para mostrar un editor verificado debes firmar:

1. `Nexet.exe`.
2. el instalador NSIS.
3. el ejecutable portable.

Usa un certificado de firma de código válido y sello de tiempo. No incluyas el archivo `.pfx` ni su contraseña en Git, ZIP o instaladores.

## Reporte de vulnerabilidades

No publiques detalles sensibles en issues públicos. Comparte el problema de manera privada con versión, pasos de reproducción e impacto.
