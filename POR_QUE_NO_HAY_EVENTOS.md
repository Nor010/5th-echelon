# 🔍 Por Qué No Hay Eventos en la Base de Datos

## ✅ Estado Actual

- ✅ Servidor corriendo correctamente
- ✅ TrackingProtocol3 registrado (línea 101 en `main.rs`)
- ✅ Sesión creada en los logs: `Client creates session: session_id: 2`
- ✅ Participantes agregados: `Client adds participants`
- ❌ **No hay eventos en `game_events` ni `coop_statistics`**

---

## 🎯 Razón Principal

**Los eventos de tracking (PLAYER_KILL, PLAYER_DEATH, etc.) solo se envían cuando estás jugando una misión coop activa**, no cuando:
- Estás en el menú principal
- Estás en el lobby
- Acabas de crear una sesión
- Estás esperando a que otros jugadores se unan

---

## 📋 Qué Debe Suceder Para Ver Eventos

### 1. Crear Sesión Coop ✅ (Ya lo hiciste)
```
INFO: Client creates session: session_id: 2
INFO: Client adds participants
```

### 2. Invitar o Unirse a la Sesión
- Invita a tu amigo desde el juego
- O únete a una sesión existente

### 3. Iniciar una Misión Coop
- Selecciona una misión coop del juego
- **Presiona "Iniciar" o "Play"**
- El juego debe cargar la misión

### 4. Jugar la Misión
**Solo durante el gameplay** es cuando se envían eventos:
- `PLAYER_KILL` - Cuando eliminas a un enemigo
- `PLAYER_DEATH` - Cuando mueres
- `PLAYER_DETECT` - Cuando eres detectado
- `PLAYER_REVIVE` - Cuando revives a un compañero

---

## 🔍 Cómo Verificar que Está Funcionando

### Método 1: Observar Logs del Servidor

**Mientras juegas la misión coop**, deberías ver en los logs:

```
INFO: Looking for protocol [número], method [número]
INFO: Calling TrackingProtocol3.SendTags
INFO: Player 1004 got a kill in session 2
INFO: Player 1004 died in session 2
```

**Si NO ves estas líneas**, significa que:
- El juego aún no ha iniciado la misión (solo estás en lobby)
- O el juego no está enviando eventos (puede requerir ajustes en los hooks)

---

### Método 2: Verificar Base de Datos

**Después de jugar una misión** (no solo crear una sesión):

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Ver si hay eventos
sqlite3 5th-echelon.db "SELECT COUNT(*) FROM game_events;"

# Ver estadísticas
sqlite3 5th-echelon.db "SELECT COUNT(*) FROM coop_statistics;"
```

**Si ambos retornan `0`**, significa que:
- No has jugado una misión todavía (solo creaste sesión)
- O el juego no está enviando eventos de tracking

---

## 🎮 Pasos Completos para Probar

1. **Inicia el servidor**:
   ```powershell
   cargo run -p dedicated_server --release
   ```

2. **Abre el launcher** y conecta

3. **Abre el juego** desde el launcher

4. **Crea una sesión coop** (esto ya lo hiciste)

5. **Invita a tu amigo** (o únete con él)

6. **⚠️ IMPORTANTE: Inicia una misión coop**
   - Selecciona una misión del juego
   - Presiona "Iniciar" o "Play"
   - Espera a que cargue la misión
   - **Ahora sí deberías estar jugando**

7. **Durante el gameplay**:
   - Elimina al menos 1 enemigo (kill)
   - Muere al menos 1 vez (si es posible)
   - Sé detectado al menos 1 vez

8. **Observa los logs del servidor** - deberías ver:
   ```
   INFO: Calling TrackingProtocol3.SendTags
   INFO: Player X got a kill in session Y
   ```

9. **Después de la misión**, verifica la base de datos:
   ```powershell
   sqlite3 5th-echelon.db "SELECT event_type, timestamp FROM game_events ORDER BY timestamp DESC LIMIT 10;"
   ```

---

## 🚨 Posibles Problemas

### Problema 1: El juego no envía eventos de tracking

**Síntomas**:
- Juegas una misión coop completa
- No ves `Calling TrackingProtocol3.SendTags` en los logs
- No hay eventos en la base de datos

**Posibles causas**:
- El juego requiere condiciones específicas para enviar eventos
- Los hooks del juego necesitan modificarse para forzar el envío de eventos
- El protocolo de tracking no se está invocando desde el lado del cliente

**Solución**:
- Verificar si el juego originalmente enviaba estos eventos al servidor original de Ubisoft
- Puede requerir investigación adicional en los hooks (`hooks/src/tracking.rs`)

---

### Problema 2: La sesión se crea pero no se juega

**Síntomas**:
- Ves `CreateSession` en los logs
- Pero nunca ves eventos de tracking
- La sesión se abandona rápidamente (`AbandonSession`)

**Solución**:
- Asegúrate de iniciar una misión coop, no solo crear una sesión
- El juego debe estar en gameplay activo para enviar eventos

---

## ✅ Resumen

**Estado actual**: Todo está configurado correctamente, pero necesitas **jugar una misión coop activa** para generar eventos.

**Próximo paso**: Invita a alguien, inicia una misión coop, y **juega la misión**. Durante el gameplay es cuando deberías ver eventos en los logs y en la base de datos.

