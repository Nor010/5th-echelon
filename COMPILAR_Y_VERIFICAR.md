# 🚀 Guía: Compilar y Verificar desde PowerShell Normal

## ✅ Pre-requisitos Verificados

Ya confirmamos que tienes todo instalado:
- ✅ Rust 1.91.0
- ✅ Cargo 1.91.0  
- ✅ Protoc 33.0
- ✅ Just 1.43.0
- ✅ Git 2.49.0

---

## Paso 1: Abrir PowerShell Normal

1. Presiona `Win + X`
2. Selecciona **"Windows PowerShell"** o **"Terminal"**
3. O busca "PowerShell" en el menú de inicio

---

## Paso 2: Navegar al Proyecto

En PowerShell, ejecuta:

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
```

Verifica que estás en el lugar correcto:

```powershell
pwd
# Debería mostrar: C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

ls Cargo.toml
# Debería mostrar el archivo Cargo.toml
```

---

## Paso 3: Verificar Herramientas

Ejecuta esto para confirmar que todo está listo:

```powershell
rustc --version
cargo --version
protoc --version
```

**Esperado:**
```
rustc 1.91.0 (f8297e351 2025-10-28)
cargo 1.91.0 (ea2d97820 2025-10-10)
libprotoc 33.0
```

Si todo funciona, continúa. Si hay errores, compártelos.

---

## Paso 4: Compilar el Proyecto

### Primera Compilación (10-20 minutos)

```powershell
cargo build -p dedicated_server
```

**¿Qué está pasando?**
1. Descarga todas las dependencias (~500MB)
2. Compila cientos de librerías de Rust
3. Compila nuestro código del servidor

**Indicadores de progreso:**
- Verás muchas líneas como: `Compiling xyz v1.2.3`
- Al final deberías ver: `Finished dev [unoptimized + debuginfo] target(s) in XX.XXs`

**Si hay errores:**
- Cópialos aquí y los revisamos
- Error común: Si dice que falta `protoc`, verifica que `protoc --version` funciona

### Compilaciones Siguientes (1-3 minutos)

Después de la primera vez, las compilaciones serán mucho más rápidas porque solo recompila lo que cambió.

---

## Paso 5: Verificar que Compiló Exitosamente

Deberías ver al final:

```
Finished dev [unoptimized + debuginfo] target(s) in XX.XXs
```

Y el ejecutable debería estar en:
```
target\debug\dedicated_server.exe
```

Verifica:

```powershell
Test-Path target\debug\dedicated_server.exe
```

Debería retornar: `True`

---

## Paso 6: Ejecutar el Servidor

```powershell
cargo run -p dedicated_server
```

O si prefieres usar el binario directamente:

```powershell
.\target\debug\dedicated_server.exe
```

### ¿Qué deberías ver?

Deberías ver logs como:

```
INFO: Server starting...
INFO: Database initialized
```

**IMPORTANTE**: 
- Deja el servidor corriendo **al menos 10 segundos** para que las migraciones se ejecuten
- Puedes detenerlo con `Ctrl + C` después

---

## Paso 7: Verificar Base de Datos y Migraciones

### Opción A: Verificar que el archivo existe

```powershell
Test-Path 5th-echelon.db
```

**Esperado**: `True`

### Opción B: Verificar tamaño del archivo

```powershell
Get-Item 5th-echelon.db | Select-Object Name, Length, LastWriteTime
```

Debería mostrar el archivo con tamaño > 0 bytes.

### Opción C: Si tienes SQLite3 instalado

```powershell
# Ver todas las tablas
sqlite3 5th-echelon.db ".tables"

# Deberías ver: game_events, coop_statistics, game_sessions, users, etc.
```

### Opción D: Verificar estructura de nuestras tablas nuevas

```powershell
# Ver estructura de game_events
sqlite3 5th-echelon.db ".schema game_events"

# Ver estructura de coop_statistics  
sqlite3 5th-echelon.db ".schema coop_statistics"
```

**Esperado para game_events:**
```sql
CREATE TABLE game_events (
  id INTEGER PRIMARY KEY,
  game_session_id INTEGER NOT NULL REFERENCES game_sessions(id) ON DELETE CASCADE,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  event_type TEXT NOT NULL,
  event_data TEXT,
  timestamp TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

**Esperado para coop_statistics:**
```sql
CREATE TABLE coop_statistics (
  id INTEGER PRIMARY KEY,
  game_session_id INTEGER NOT NULL REFERENCES game_sessions(id) ON DELETE CASCADE,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  kills INTEGER DEFAULT 0,
  deaths INTEGER DEFAULT 0,
  detects INTEGER DEFAULT 0,
  revives INTEGER DEFAULT 0,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(game_session_id, user_id)
);
```

---

## Paso 8: Verificar en los Logs del Servidor

Si ejecutaste el servidor, revisa los logs. Deberías ver:

```
INFO: Database initialized
```

Si hay errores de migración, aparecerán ahí.

---

## ✅ Checklist Final

Marca cuando completes cada paso:

- [ ] PowerShell abierto fuera de Cursor
- [ ] Navegado al directorio correcto
- [ ] `cargo --version` funciona
- [ ] `rustc --version` funciona  
- [ ] `protoc --version` funciona
- [ ] `cargo build -p dedicated_server` completó sin errores
- [ ] `cargo run -p dedicated_server` ejecuta el servidor
- [ ] `5th-echelon.db` existe en el directorio
- [ ] Tablas `game_events` y `coop_statistics` existen (si usaste sqlite3)

---

## 🎯 Siguiente Paso

Una vez que todo esté verificado:

1. **El servidor está listo** para recibir conexiones
2. **Las tablas están creadas** y listas para almacenar estadísticas
3. **Puedes conectarte** con el launcher y empezar a jugar en coop
4. **Los eventos se guardarán** automáticamente cuando juegues

---

## 🐛 Si Algo Falla

### Error: "could not find `Cargo.toml`"

**Solución**: No estás en el directorio correcto
```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
```

### Error: "failed to run custom build command for `prost-build`"

**Solución**: 
1. Verifica `protoc --version` funciona
2. Si no, configura: `$env:PROTOC = "C:\ruta\a\protoc.exe"`

### Error: "linker `link.exe` not found"

**Solución**: Necesitas Visual Studio Build Tools (pero como funciona en PowerShell normal, probablemente ya lo tienes)

### Base de datos no se crea

**Solución**:
1. Verifica que el servidor ejecutó al menos 10 segundos
2. Verifica que no hay errores en los logs
3. Elimina `5th-echelon.db` si existe y reinicia el servidor

---

## 📝 Comandos de Referencia

```powershell
# Navegar al proyecto
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Compilar
cargo build -p dedicated_server

# Ejecutar
cargo run -p dedicated_server

# Verificar BD
Test-Path 5th-echelon.db

# Ver tablas (si tienes sqlite3)
sqlite3 5th-echelon.db ".tables"
sqlite3 5th-echelon.db ".schema game_events"
```

---

¡Adelante! Ejecuta los pasos y dime qué ves en cada uno. 🚀

