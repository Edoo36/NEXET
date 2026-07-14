# Nexet 1.1.6 — Playlist Navbar Button Fix

## Corregido

El botón `+` de **Nueva playlist** ya no utiliza `prompt()`.

Ahora:

1. Abre directamente el modal de playlists.
2. Enfoca automáticamente el campo de nombre.
3. Permite crear con el botón o presionando Enter.
4. Incluye un listener de respaldo para evitar que futuros cambios de interfaz vuelvan a romperlo.

No se modificaron descargas, USB, reproductor ni animaciones.

## Compilar

```text
CREAR_EJECUTABLES.cmd
```
