# Checklist de publicación segura

## Código

- [ ] `npm run release:check` termina sin errores.
- [ ] No hay `shell: true`.
- [ ] No existen scripts remotos.
- [ ] No se añadieron canales IPC sin validación.
- [ ] La vista previa no acepta rutas locales ni protocolos distintos de HTTP/HTTPS.

## Dependencias

- [ ] Ejecutar `npm audit`.
- [ ] Revisar cambios de Electron y electron-builder.
- [ ] Copiar binarios desde fuentes oficiales.
- [ ] Ejecutar `PREPARAR_BINARIOS.cmd`.
- [ ] Revisar `bin/integrity.json`.

## Pruebas

- [ ] Instalar en una cuenta de Windows limpia.
- [ ] Probar sin Node.js ni FFmpeg global.
- [ ] Probar descarga, vista previa, biblioteca, playlists y USB.
- [ ] Verificar que Nexet no solicite administrador.
- [ ] Confirmar que solo escribe en AppData, Música, Descargas o carpetas elegidas.

## Firma

- [ ] Firmar ejecutables.
- [ ] Aplicar sello de tiempo.
- [ ] Ejecutar `signtool verify /pa /all /v`.
- [ ] No distribuir una compilación diferente de la firmada.

## Publicación

- [ ] Publicar mediante HTTPS.
- [ ] Publicar SHA-256 del instalador.
- [ ] Escanear el archivo final.
- [ ] Enviar falsos positivos al proveedor antivirus indicando que es una aplicación limpia.
