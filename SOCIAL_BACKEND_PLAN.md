# Plan del backend social

## Ya incluido
- Perfil local.
- Foto local.
- Amigos de demostración.
- Muro local.
- Recomendaciones de canciones.
- Calificación de playlists.
- Privacidad de actividad.

## Requiere servidor desplegado
- Registro real.
- Inicio de sesión.
- Verificación de correo.
- Recuperación de contraseña.
- Solicitudes de amistad reales.
- Sincronización del muro.
- Presencia en línea.
- Streaming o descarga entre computadoras.
- Notificaciones.

## Arquitectura recomendada
- API HTTPS.
- PostgreSQL.
- Servicio de correo transaccional.
- WebSocket para presencia y notificaciones.
- Servicio local de streaming con tokens de corta duración.
- WebRTC o relay para redes diferentes.
