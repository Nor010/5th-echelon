# 🎯 Cómo Verificar que las Estadísticas Coop Funcionan

## ✅ Estado Actual

- ✅ Servidor corriendo correctamente
- ✅ Launcher configurado y funcionando
- ✅ Host puede acceder al modo Online
- ⏳ Estadísticas coop aún no probadas

---

## 🔍 Método 1: Observar Logs del Servidor (Más Fácil)

**Mientras juegas coop**, observa la terminal donde corre el servidor. Deberías ver mensajes como:

```
INFO: Player 1003 got a kill in session 5
INFO: Player 1003 died in session 5
INFO: Player 1003 detected in session 5
INFO: Player 1003 revived someone in session 5
```

### Qué Significa:
- **`Player 1003`**: Tu `user_id` en la base de datos
- **`session 5`**: El ID de la sesión coop que creaste
- Si ves estos mensajes, **las estadísticas se están guardando** ✅

---

## 🔍 Método 2: Verificar Base de Datos Después de Jugar

### Paso 1: Detén el Servidor

Después de jugar una misión coop, presiona `Ctrl + C` en la terminal del servidor.

### Paso 2: Consultar la Base de Datos

Abre PowerShell y ejecuta:

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Ver tus eventos más recientes
sqlite3 5th-echelon.db "SELECT event_type, timestamp FROM game_events ORDER BY timestamp DESC LIMIT 10;"

# Ver tus estadísticas de la última sesión
sqlite3 5th-echelon.db "SELECT u.username, cs.kills, cs.deaths, cs.detects, cs.revives FROM coop_statistics cs JOIN users u ON cs.user_id = u.id ORDER BY cs.updated_at DESC LIMIT 10;"
```

### Qué Esperar:

**Si hay datos**:
```
PLAYER_KILL|2025-11-01 19:30:15
PLAYER_DEATH|2025-11-01 19:31:22
PLAYER_DETECT|2025-11-01 19:32:10
```

```
mainorlap|5|2|3|1
```

**Si no hay datos**:
- Puede que el juego aún no haya enviado eventos
- Verifica que estás en una sesión coop activa (no solo en el lobby)
- Revisa los logs del servidor para ver si hay errores

---

## 🔍 Método 3: Verificación Completa (SQL)

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Ver todas las tablas
sqlite3 5th-echelon.db ".tables"

# Contar eventos guardados
sqlite3 5th-echelon.db "SELECT COUNT(*) as total_eventos FROM game_events;"

# Ver estadísticas por tipo de evento
sqlite3 5th-echelon.db "SELECT event_type, COUNT(*) as cantidad FROM game_events GROUP BY event_type;"

# Ver todas las estadísticas coop guardadas
sqlite3 5th-echelon.db "SELECT u.username, cs.kills, cs.deaths, cs.detects, cs.revives, cs.game_session_id FROM coop_statistics cs JOIN users u ON cs.user_id = u.id;"
```

---

## 🎮 Pasos para Probar

1. **Inicia el servidor**:
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   cargo run -p dedicated_server --release
   ```

2. **Abre el launcher** y conecta con tu perfil (Server: `26.99.24.153`)

3. **Inicia el juego** desde el launcher

4. **Crea una sesión coop** en el juego

5. **Invita a tu amigo** (o juega solo si es posible)

6. **Juega una misión** y realiza acciones:
   - Haz al menos 1 kill
   - Muere al menos 1 vez (si es posible)
   - Sé detectado al menos 1 vez
   - Revive a tu amigo (si es posible)

7. **Observa los logs del servidor** - deberías ver mensajes de kills/deaths

8. **Finaliza la misión** y detén el servidor (`Ctrl + C`)

9. **Consulta la base de datos** usando los comandos de arriba

---

## ✅ Indicadores de Éxito

### Si Todo Funciona:

1. **Logs muestran**:
   ```
   INFO: Player X got a kill in session Y
   INFO: Player X died in session Y
   ```

2. **Base de datos contiene**:
   - Filas en `game_events` con `event_type = 'PLAYER_KILL'`
   - Filas en `coop_statistics` con `kills > 0`

### Si No Funciona:

1. **No hay mensajes en logs**:
   - Verifica que estás en sesión coop **activa** (no solo lobby)
   - Verifica que el servidor está recibiendo tráfico del juego

2. **Errores en logs**:
   - `Error saving game event` → Problema de base de datos
   - `User not in active session` → Normal si el evento llega fuera de sesión

3. **No hay datos en BD**:
   - Verifica que la migración se ejecutó: `sqlite3 5th-echelon.db ".schema game_events"`
   - Verifica que el servidor no tiene errores de conexión

---

## 📝 Próximos Pasos (Opcional)

Si las estadísticas funcionan, podrías:

1. **Agregar una ventana en el overlay** (`hooks/src/overlay.rs`) para mostrar estadísticas en tiempo real
2. **Crear un endpoint API** para consultar estadísticas desde fuera del juego
3. **Agregar más eventos** (headshots, stealth kills, etc.)

Pero por ahora, **solo verifica que los datos se guardan** en la base de datos.

---

**¡Listo para probar!** 🚀

Cuando juegues coop, avísame qué ves en los logs del servidor y si encuentras datos en la base de datos.

