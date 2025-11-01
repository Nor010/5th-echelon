# 🚀 Instrucciones Rápidas - Ejecutar Localmente

## 1️⃣ Compilar y Ejecutar Servidor

```bash
# Opción 1: Modo debug (compila rápido, ejecuta más lento)
just serve

# Opción 2: Modo release (compila lento, ejecuta rápido)
just serve_release

# Opción 3: Solo compilar sin ejecutar
cargo build -p dedicated_server
```

## 2️⃣ Verificar que Funciona

### A. Verificar que compila sin errores:
```bash
cargo check -p dedicated_server
```

### B. Verificar base de datos (después de ejecutar):
```bash
# Si tienes sqlite3 instalado
sqlite3 5th-echelon.db ".tables"
# Deberías ver: game_events, coop_statistics
```

### C. Ver logs mientras juegas:
Cuando hagas kills en coop, deberías ver:
```
Player 1000 got a kill in session 1
Player 1000 died in session 1
```

## 3️⃣ Probar con el Juego

1. **Abre el launcher** en otra terminal:
   ```bash
   just launch
   ```

2. **Conéctate al servidor local**:
   - IP: `127.0.0.1` o `localhost`
   - Puerto: el que configuraste (por defecto probablemente 3074)

3. **Crea una sesión coop** con tu amigo

4. **Juega y verifica los logs** del servidor

## 4️⃣ Consultar Estadísticas en BD

### Usando sqlite3:

```sql
-- Ver todos los eventos guardados
SELECT * FROM game_events ORDER BY timestamp DESC LIMIT 10;

-- Ver solo kills
SELECT * FROM game_events WHERE event_type = 'PLAYER_KILL';

-- Ver estadísticas de una sesión
SELECT 
    u.username,
    cs.kills,
    cs.deaths,
    cs.detects,
    cs.revives
FROM coop_statistics cs
INNER JOIN users u ON cs.user_id = u.id
WHERE cs.game_session_id = 1;
```

## 📁 Archivos Creados/Modificados

### ✅ Creados:
- `dedicated_server/src/storage/migrations/20251031133554_coop_statistics.sql`
- `GUIA_IMPLEMENTACION_LOCAL.md` (guía completa)
- `RESUMEN_CAMBIOS.md` (resumen técnico)
- `INSTRUCCIONES_RAPIDAS.md` (este archivo)

### ✅ Modificados:
- `dedicated_server/src/storage/mod.rs` - Métodos para guardar/obtener stats
- `dedicated_server/src/tracking.rs` - Procesa eventos PLAYER_KILL, etc.
- `dedicated_server/src/main.rs` - Pasa storage a tracking

## ⚠️ Solución Rápida de Problemas

### Error de compilación:
```bash
cargo clean
cargo build -p dedicated_server
```

### Base de datos corrupta:
```bash
# Eliminar y dejar que se recree
rm 5th-echelon.db
# Reiniciar servidor
just serve
```

### No se guardan eventos:
- Verificar que estás en una sesión coop activa
- Revisar logs del servidor para errores
- Verificar que la migración se ejecutó (ver tablas con sqlite3)

## 📚 Documentación Completa

- **Guía paso a paso**: Ver `GUIA_IMPLEMENTACION_LOCAL.md`
- **Resumen técnico**: Ver `RESUMEN_CAMBIOS.md`
- **Análisis original**: Ver `ANALISIS_COOP_ESTADISTICAS.md`

---

**¿Listo?** Ejecuta `just serve` y empieza a jugar! 🎮

