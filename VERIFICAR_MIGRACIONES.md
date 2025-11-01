# ✅ Verificar Migraciones de Base de Datos

## Comandos Rápidos para Verificar

### 1. Verificar que la Base de Datos Existe

```powershell
Test-Path 5th-echelon.db
```

**Esperado**: `True`

### 2. Ver Detalles del Archivo

```powershell
Get-Item 5th-echelon.db | Select-Object Name, Length, LastWriteTime
```

**Esperado**: 
- `Length` > 0 (tiene contenido)
- `LastWriteTime` es reciente (cuando ejecutaste el servidor)

### 3. Ver Todas las Tablas (si tienes sqlite3)

```powershell
sqlite3 5th-echelon.db ".tables"
```

**Deberías ver**:
```
game_events        participants       users
coop_statistics    station_urls       game_sessions
invites
```

### 4. Ver Estructura de game_events

```powershell
sqlite3 5th-echelon.db ".schema game_events"
```

**Esperado**:
```sql
CREATE TABLE game_events (
  id INTEGER PRIMARY KEY,
  game_session_id INTEGER NOT NULL,
  user_id INTEGER NOT NULL,
  event_type TEXT NOT NULL,
  event_data TEXT,
  timestamp TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

### 5. Ver Estructura de coop_statistics

```powershell
sqlite3 5th-echelon.db ".schema coop_statistics"
```

**Esperado**:
```sql
CREATE TABLE coop_statistics (
  id INTEGER PRIMARY KEY,
  game_session_id INTEGER NOT NULL,
  user_id INTEGER NOT NULL,
  kills INTEGER DEFAULT 0,
  deaths INTEGER DEFAULT 0,
  detects INTEGER DEFAULT 0,
  revives INTEGER DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(game_session_id, user_id)
);
```

### 6. Ver Índices Creados

```powershell
sqlite3 5th-echelon.db ".indices game_events"
sqlite3 5th-echelon.db ".indices coop_statistics"
```

**Deberías ver índices como**:
- `idx_game_events_session`
- `idx_game_events_user`
- `idx_coop_stats_session`

---

## ✅ Checklist de Verificación

Ejecuta estos comandos y marca cuando cada uno funcione:

- [ ] `Test-Path 5th-echelon.db` retorna `True`
- [ ] Archivo tiene tamaño > 0 bytes
- [ ] `sqlite3 .tables` muestra `game_events`
- [ ] `sqlite3 .tables` muestra `coop_statistics`
- [ ] `.schema game_events` muestra la estructura correcta
- [ ] `.schema coop_statistics` muestra la estructura correcta

---

## 🎉 Si Todo Está Bien

Si todas las verificaciones pasan, significa que:
- ✅ Las migraciones se ejecutaron correctamente
- ✅ Las tablas están creadas y listas
- ✅ El sistema está preparado para guardar estadísticas de coop

**Próximo paso**: Configurar Radmin VPN y probar la conexión con tu amigo.

