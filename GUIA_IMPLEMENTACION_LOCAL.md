# Guía de Implementación Local - Estadísticas Coop

Esta guía te ayudará a implementar y probar las mejoras de estadísticas coop localmente antes de enviar un PR.

## 📋 Tabla de Contenidos

1. [Requisitos Previos](#requisitos-previos)
2. [Estructura de Archivos](#estructura-de-archivos)
3. [Paso 1: Crear Migración de Base de Datos](#paso-1-crear-migración-de-base-de-datos)
4. [Paso 2: Agregar Métodos en Storage](#paso-2-agregar-métodos-en-storage)
5. [Paso 3: Modificar Tracking para Guardar Eventos](#paso-3-modificar-tracking-para-guardar-eventos)
6. [Paso 4: Actualizar Player Stats](#paso-4-actualizar-player-stats)
7. [Paso 5: Compilar y Ejecutar](#paso-5-compilar-y-ejecutar)
8. [Paso 6: Probar Localmente](#paso-6-probar-localmente)
9. [Troubleshooting](#troubleshooting)

---

## Requisitos Previos

- **Rust**: Versión nightly (ver `rust-toolchain.toml`)
- **Protobuf compiler**: `protoc.exe` debe estar en PATH o variable `PROTOC`
- **just**: Para ejecutar comandos (instalar con `cargo install just`)
- **SQLite**: Ya incluido con sqlx

### Verificar Instalación

```bash
# Verificar Rust
rustc --version

# Verificar protoc
protoc --version

# Verificar just
just --version
```

---

## Estructura de Archivos

Los archivos que vamos a modificar/crear:

```
dedicated_server/
├── src/
│   ├── storage/
│   │   ├── mod.rs              ← Modificar: agregar métodos para estadísticas
│   │   └── migrations/
│   │       └── 20251031133554_coop_statistics.sql  ← Crear: nueva migración
│   ├── tracking.rs             ← Modificar: procesar eventos PLAYER_KILL
│   └── player_stats.rs        ← Modificar: retornar estadísticas reales
```

---

## Paso 1: Crear Migración de Base de Datos

✅ **YA CREADO**: `dedicated_server/src/storage/migrations/20251031133554_coop_statistics.sql`

Esta migración crea:
- Tabla `game_events`: almacena todos los eventos del juego
- Tabla `coop_statistics`: estadísticas agregadas por jugador y sesión

### Ubicación
```
dedicated_server/src/storage/migrations/20251031133554_coop_statistics.sql
```

### Cómo Funciona
Las migraciones se ejecutan **automáticamente** cuando inicias el servidor. El código en `storage/mod.rs` línea 39 ejecuta:
```rust
sqlx::migrate!("src/storage/migrations").run(&pool).await?;
```

No necesitas ejecutar nada manualmente, solo asegúrate de que el archivo esté en la carpeta correcta.

---

## Paso 2: Agregar Métodos en Storage

**Archivo**: `dedicated_server/src/storage/mod.rs`

Necesitas agregar métodos para:
1. Guardar eventos en `game_events`
2. Actualizar estadísticas en `coop_statistics`
3. Obtener estadísticas de una sesión

### Métodos a Agregar

```rust
// Guardar un evento de tracking
pub async fn save_game_event_async(
    &self,
    game_session_id: u32,
    user_id: u32,
    event_type: &str,
    event_data: Option<&str>,
) -> Result<()> {
    sqlx::query(
        "INSERT INTO game_events (game_session_id, user_id, event_type, event_data) VALUES (?, ?, ?, ?)"
    )
    .bind(game_session_id)
    .bind(user_id)
    .bind(event_type)
    .bind(event_data)
    .execute(&self.pool)
    .await?;
    Ok(())
}

// Obtener sesión activa de un usuario
pub async fn get_active_session_for_user_async(&self, user_id: u32) -> Result<Option<u32>> {
    let row = sqlx::query_as::<_, (Option<u32>,)>(
        "SELECT g.id FROM game_sessions g
         INNER JOIN participants p ON g.id = p.game_id
         WHERE p.user_id = ? AND g.destroyed_at IS NULL
         LIMIT 1"
    )
    .bind(user_id)
    .fetch_optional(&self.pool)
    .await?;
    
    Ok(row.and_then(|r| r.0))
}

// Incrementar estadística (kills, deaths, etc.)
pub async fn increment_coop_stat_async(
    &self,
    game_session_id: u32,
    user_id: u32,
    stat_type: &str, // "kills", "deaths", "detects", "revives"
) -> Result<()> {
    // Primero asegurar que existe el registro
    sqlx::query(
        "INSERT OR IGNORE INTO coop_statistics (game_session_id, user_id, kills, deaths, detects, revives)
         VALUES (?, ?, 0, 0, 0, 0)"
    )
    .bind(game_session_id)
    .bind(user_id)
    .execute(&self.pool)
    .await?;
    
    // Actualizar el stat correspondiente
    let column = match stat_type {
        "kills" => "kills = kills + 1",
        "deaths" => "deaths = deaths + 1",
        "detects" => "detects = detects + 1",
        "revives" => "revives = revives + 1",
        _ => return Err(eyre!("Invalid stat type")),
    };
    
    let query = format!(
        "UPDATE coop_statistics SET {}, updated_at = CURRENT_TIMESTAMP WHERE game_session_id = ? AND user_id = ?",
        column
    );
    
    sqlx::query(&query)
        .bind(game_session_id)
        .bind(user_id)
        .execute(&self.pool)
        .await?;
    
    Ok(())
}

// Obtener estadísticas de una sesión
pub async fn get_coop_statistics_async(&self, game_session_id: u32) -> Result<Vec<CoopStatistic>> {
    Ok(sqlx::query_as(
        "SELECT cs.user_id, u.username, cs.kills, cs.deaths, cs.detects, cs.revives
         FROM coop_statistics cs
         INNER JOIN users u ON cs.user_id = u.id
         WHERE cs.game_session_id = ?"
    )
    .bind(game_session_id)
    .fetch_all(&self.pool)
    .await?)
}

// Versiones síncronas usando run()
pub fn save_game_event(&self, game_session_id: u32, user_id: u32, event_type: &str, event_data: Option<&str>) -> Result<()> {
    run(self.save_game_event_async(game_session_id, user_id, event_type, event_data))?
}

pub fn get_active_session_for_user(&self, user_id: u32) -> Result<Option<u32>> {
    run(self.get_active_session_for_user_async(user_id))?
}

pub fn increment_coop_stat(&self, game_session_id: u32, user_id: u32, stat_type: &str) -> Result<()> {
    run(self.increment_coop_stat_async(game_session_id, user_id, stat_type))?
}

pub fn get_coop_statistics(&self, game_session_id: u32) -> Result<Vec<CoopStatistic>> {
    run(self.get_coop_statistics_async(game_session_id))?
}
```

### Estructura para CoopStatistic

Agregar al final del archivo:

```rust
#[derive(Debug, sqlx::FromRow)]
pub struct CoopStatistic {
    pub user_id: u32,
    pub username: String,
    pub kills: i32,
    pub deaths: i32,
    pub detects: i32,
    pub revives: i32,
}
```

---

## Paso 3: Modificar Tracking para Guardar Eventos

**Archivo**: `dedicated_server/src/tracking.rs`

### Cambios Necesarios

1. Agregar Storage al struct
2. Modificar `send_tags` para procesar eventos
3. Parsear eventos `PLAYER_KILL`, `PLAYER_DEATH`, etc.

### Código Modificado

```rust
use std::sync::Arc;
use storage::Storage;

/// Implementation of the `TrackingProtocol3ServerTrait` for handling tracking requests.
struct TrackingProtocol3ServerImpl {
    storage: Arc<Storage>,
}

impl<T> TrackingProtocol3ServerTrait<T> for TrackingProtocol3ServerImpl {
    // ... get_configuration sin cambios ...

    fn send_tags(
        &self,
        logger: &Logger,
        _ctx: &Context,
        ci: &mut ClientInfo<T>,
        request: SendTagsRequest,
        _client_registry: &ClientRegistry<T>,
        _socket: &std::net::UdpSocket,
    ) -> Result<SendTagsResponse, Error> {
        let user_id = login_required(&*ci)?;
        
        // Obtener sesión activa del usuario
        let Some(game_session_id) = self.storage.get_active_session_for_user(user_id)
            .map_err(|e| {
                error!(logger, "Error getting active session: {e}");
                Error::InternalError
            })? else {
            // Usuario no está en ninguna sesión activa, solo registrar evento
            debug!(logger, "User {} not in active session, skipping stat update", user_id);
            return Ok(SendTagsResponse);
        };
        
        // Procesar cada tag recibido
        for tag in &request.tag_data {
            let event_type = &tag.tag;
            
            // Guardar evento en game_events
            if let Err(e) = self.storage.save_game_event(
                game_session_id,
                user_id,
                event_type,
                Some(&tag.attributes),
            ) {
                warn!(logger, "Error saving game event: {e}");
            }
            
            // Actualizar estadísticas según el tipo de evento
            let stat_type = match event_type.as_str() {
                "PLAYER_KILL" => {
                    info!(logger, "Player {} got a kill in session {}", user_id, game_session_id);
                    Some("kills")
                }
                "PLAYER_DEATH" => {
                    info!(logger, "Player {} died in session {}", user_id, game_session_id);
                    Some("deaths")
                }
                "PLAYER_DETECT" => Some("detects"),
                "PLAYER_REVIVE" => Some("revives"),
                _ => None,
            };
            
            if let Some(stat) = stat_type {
                if let Err(e) = self.storage.increment_coop_stat(game_session_id, user_id, stat) {
                    warn!(logger, "Error incrementing stat {} for user {}: {e}", stat, user_id);
                }
            }
        }
        
        Ok(SendTagsResponse)
    }
}

/// Creates a new boxed `TrackingProtocol3Server` instance.
pub fn new_protocol<T: 'static>(storage: Arc<Storage>) -> Box<dyn Protocol<T>> {
    Box::new(TrackingProtocol3Server::new(TrackingProtocol3ServerImpl {
        storage,
    }))
}
```

### Actualizar main.rs

En `dedicated_server/src/main.rs`, línea ~100, cambiar:
```rust
// ANTES:
handler.register_protocol(tracking::new_protocol());

// DESPUÉS:
handler.register_protocol(tracking::new_protocol(Arc::clone(storage)));
```

---

## Paso 4: Actualizar Player Stats

**Archivo**: `dedicated_server/src/player_stats.rs`

Modificar para que retorne estadísticas reales en lugar de valores hardcoded.

(Esta parte es más compleja porque requiere entender el formato exacto que espera el juego. Por ahora podemos mantenerlo simple y agregarlo después).

---

## Paso 5: Compilar y Ejecutar

### Compilar el Servidor

```bash
# Opción 1: Modo debug (compila más rápido)
just serve

# Opción 2: Modo release (más rápido en ejecución)
just serve_release
```

### Verificar que Compila

```bash
# Solo compilar sin ejecutar
cargo build -p dedicated_server

# Verificar errores de lint
cargo clippy -p dedicated_server
```

### Ejecutar Servidor

El servidor se ejecutará en:
- **Puerto**: Configurado en la línea de comandos (por defecto probablemente 3074)
- **Base de datos**: Se crea automáticamente como `5th-echelon.db` en el directorio actual

Verás en los logs si la migración se ejecutó correctamente.

---

## Paso 6: Probar Localmente

### 1. Verificar Base de Datos

Después de ejecutar el servidor, verifica que las tablas se crearon:

```bash
# Usar sqlite3 (si lo tienes instalado)
sqlite3 5th-echelon.db ".schema game_events"
sqlite3 5th-echelon.db ".schema coop_statistics"
```

### 2. Iniciar Sesión de Prueba

1. Abre el launcher: `just launch`
2. Conéctate al servidor local
3. Crea un usuario si es necesario
4. Crea una sesión coop

### 3. Verificar Eventos

Cuando juegues, deberías ver en los logs del servidor:
```
Player 1000 got a kill in session 1
Player 1000 died in session 1
```

### 4. Verificar Base de Datos

```sql
-- Ver eventos guardados
SELECT * FROM game_events WHERE event_type = 'PLAYER_KILL';

-- Ver estadísticas
SELECT * FROM coop_statistics;
```

---

## Troubleshooting

### Error: "Migration failed"

- **Causa**: Error de sintaxis SQL en la migración
- **Solución**: Verificar que el archivo SQL es válido
- **Fix**: Eliminar `5th-echelon.db` y reiniciar el servidor

### Error: "No such table: game_events"

- **Causa**: Migración no se ejecutó
- **Solución**: Verificar que el archivo está en `dedicated_server/src/storage/migrations/`
- **Fix**: Eliminar `5th-echelon.db` y reiniciar

### Error: "Cannot find user session"

- **Causa**: El usuario no está en ninguna sesión activa
- **Solución**: Normal si el evento llega antes de crear sesión o después de cerrarla
- **Fix**: Agregar validación para ignorar eventos sin sesión

### El servidor no inicia

- Verificar que no hay otro proceso usando el puerto
- Verificar logs para ver el error exacto
- Intentar `cargo clean` y recompilar

---

## Siguientes Pasos

Una vez que funcione localmente:

1. ✅ Agregar tests unitarios
2. ✅ Agregar documentación
3. ✅ Verificar que no rompe funcionalidad existente
4. ✅ Preparar PR con descripción clara

---

## Archivos Resumen

| Archivo | Acción | Estado |
|---------|--------|--------|
| `migrations/20251031133554_coop_statistics.sql` | ✅ Creado | Listo |
| `storage/mod.rs` | ⏳ Modificar | Pendiente |
| `tracking.rs` | ⏳ Modificar | Pendiente |
| `main.rs` | ⏳ Modificar | Pendiente |
| `player_stats.rs` | ⏳ Modificar | Pendiente (opcional) |

