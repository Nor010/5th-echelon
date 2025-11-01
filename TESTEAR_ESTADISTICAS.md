# 🎮 Cómo Probar las Estadísticas Coop

## 📋 Pasos para Probar

### 1. Servidor Debe Estar Corriendo

```powershell
cargo run -p dedicated_server
```

**Deja el servidor corriendo** mientras juegas.

---

### 2. Conectar con el Launcher

En otra terminal:

```powershell
# Opción 1: Ejecutar launcher
cargo run -p launcher

# Opción 2: Si ya compilaste antes
.\target\debug\launcher.exe
```

---

### 3. Crear Sesión Coop

1. En el launcher, crea o busca una sesión coop
2. Invita a tu amigo (o únete con él)
3. Inicia una misión coop

---

### 4. Verificar que los Eventos se Guardan

Mientras juegas, revisa los **logs del servidor**. Deberías ver mensajes como:

```
INFO: Player 1000 got a kill in session 1
INFO: Player 1000 died in session 1
INFO: Player 1000 detected in session 1
```

Si ves estos mensajes, **las estadísticas se están guardando correctamente**.

---

### 5. Verificar en Base de Datos (Después de Jugar)

Después de jugar una misión, detén el servidor (`Ctrl + C`) y verifica:

#### Con SQLite3 (si lo instalaste):

```powershell
# Ver eventos guardados
sqlite3 5th-echelon.db "SELECT * FROM game_events WHERE event_type = 'PLAYER_KILL' LIMIT 10;"

# Ver estadísticas agregadas
sqlite3 5th-echelon.db "SELECT u.username, cs.kills, cs.deaths, cs.detects FROM coop_statistics cs JOIN users u ON cs.user_id = u.id WHERE cs.game_session_id = 1;"
```

#### Con DB Browser for SQLite:

1. Abre `5th-echelon.db`
2. Ve a la pestaña "Browse Data"
3. Selecciona la tabla `game_events` o `coop_statistics`
4. Deberías ver tus datos

---

## ✅ Qué Esperar

### Si Todo Funciona:

1. **Logs del servidor** muestran mensajes de kills/deaths
2. **Base de datos** contiene registros en `game_events`
3. **Estadísticas** están actualizadas en `coop_statistics`

### Si No Funciona:

1. **No hay mensajes en logs**: Verifica que estás en sesión coop activa (no solo lobby)
2. **Error "User not in active session"**: Normal si el evento llega fuera de sesión
3. **No se crean eventos**: Verifica que la migración se ejecutó (tamaño de BD es correcto)

---

## 🎯 Prueba Rápida

La forma más rápida de verificar sin herramientas externas:

1. **Juega una misión coop** y haz al menos 1 kill
2. **Revisa los logs del servidor** - deberías ver: `Player X got a kill in session Y`
3. **Si ves ese mensaje**, todo está funcionando correctamente ✅

---

**Listo para probar!** 🚀

