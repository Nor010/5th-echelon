# 🎮 Compilación y Ejecución Simple

Guía directa para compilar y ejecutar el proyecto, tanto para Host como Cliente.

---

## 📋 Pre-requisitos

Asegúrate de tener instalado (ver `INSTALACION_SIMPLE.md`):
- ✅ Rust y Cargo
- ✅ Protoc
- ✅ SQLite3 (opcional, para verificar BD)
- ✅ Just (opcional)

---

# 🖥️ PARTE 1: HOST (Servidor)

## Paso 1: Compilar el Servidor

Abre **PowerShell** y ejecuta:

```powershell
# Navegar al proyecto
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Compilar servidor
cargo build -p dedicated_server
```

**Primera vez**: 10-20 minutos  
**Siguientes veces**: 1-3 minutos

---

## Paso 2: Ejecutar el Servidor (OPCIONAL - Solo si usas Opción B)

**⚠️ NOTA**: Si vas a usar la **Opción A** (Server Management del launcher), puedes **saltar este paso**. El launcher iniciará el servidor automáticamente.

Si prefieres la **Opción B** (servidor manual), ejecuta:

```powershell
# Opción 1: Con cargo (recomendado)
cargo run -p dedicated_server --release

# Opción 2: Con just
just serve

# Opción 3: Ejecutable directo
.\target\release\dedicated_server.exe
```

**IMPORTANTE**: 
- ✅ Deja el servidor **corriendo** mientras juegas
- ✅ Deberías ver: `Listening on 0.0.0.0:21126`
- ✅ **NO cierres** esta ventana mientras juegas

---

## Paso 3: Verificar Base de Datos (Opcional)

En **otra ventana de PowerShell**:

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Verificar que existe
Test-Path 5th-echelon.db

# Ver tablas (si instalaste sqlite3)
sqlite3 5th-echelon.db ".tables"
```

---

## Paso 4: Configurar Radmin VPN

1. **Instala Radmin VPN** (si no lo tienes): https://www.radmin-vpn.com/
2. **Crea o únete a una red** (ej: `bl-aguipaiz`)
3. **Verifica tu IP**:
   ```powershell
   ipconfig
   # Busca la IP de Radmin VPN (ej: 26.99.24.153)
   ```
4. **Comparte esta IP con tu amigo**: `26.99.24.153`

---

## Paso 5: Compilar Launcher y Servidor (Host)

```powershell
# En el mismo PowerShell del proyecto
# Compilar launcher
cargo build -p launcher --release

# Compilar servidor
cargo build -p dedicated_server --release
```

---

## Paso 6: Copiar Launcher y Servidor a la Carpeta del Juego

### Encontrar la Carpeta del Juego:

**Opción 1: Automático (Ejecuta esto primero):**
```powershell
# Buscar automáticamente
$gameDir = (Get-ChildItem -Path "C:\Program Files (x86)\Steam\steamapps\common" -Filter "Blacklist_game.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1).DirectoryName

# Ver la ruta encontrada
Write-Host "Ruta encontrada: $gameDir"
```

**Opción 2: Ruta específica (Si conoces dónde está):**
```powershell
# Ruta típica de Steam
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
```

**Opción 3: Desde Steam:**
1. Click derecho en el juego → Propiedades → Archivos Locales → Explorar
2. Navega a `src\SYSTEM\`
3. Copia la ruta completa

### Copiar el Launcher y el Servidor:

```powershell
# Primero define la ruta (usa una de las opciones arriba)
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
$projectDir = "C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon"

# Verificar que la ruta existe
if (Test-Path "$gameDir\Blacklist_game.exe") {
    # Copiar launcher (release - más rápido)
    Copy-Item "$projectDir\target\release\launcher.exe" -Destination "$gameDir\launcher.exe" -Force
    
    # Copiar servidor (release - necesario para Server Management del launcher)
    Copy-Item "$projectDir\target\release\dedicated_server.exe" -Destination "$gameDir\dedicated_server.exe" -Force
    
    Write-Host "✅ Launcher y servidor copiados exitosamente" -ForegroundColor Green
} else {
    Write-Host "❌ Error: La ruta no existe o el juego no está ahí" -ForegroundColor Red
    Write-Host "Ejecuta el script: .\ENCONTRAR_RUTA_JUEGO.md" -ForegroundColor Yellow
}
```

### Verificar:

```powershell
# Debe existir Blacklist_game.exe en la misma carpeta
Test-Path "$gameDir\Blacklist_game.exe"
# Debe retornar: True

# Debe existir launcher.exe
Test-Path "$gameDir\launcher.exe"
# Debe retornar: True

# Debe existir dedicated_server.exe (para Server Management)
Test-Path "$gameDir\dedicated_server.exe"
# Debe retornar: True
```

---

## Paso 7: Ejecutar el Launcher (Host)

```powershell
cd "$gameDir"
.\launcher.exe
```

**✅ Si funciona**: Se abre el launcher sin error "Game not found"

---

## Paso 8: Configurar Servidor y Perfil en el Launcher (Host)

El launcher tiene **DOS OPCIONES** para el servidor. Elige la que prefieras:

### 🎯 OPCIÓN A: Servidor Integrado (RECOMENDADO - Más fácil)

**Usa "Server Management" en el launcher:**

1. En el launcher, ve a **"Server Management"** (pestaña o botón)
2. **Configura el servidor**:
   - **IP to listen on**: Selecciona `26.99.24.153 (Radmin VPN)` o "All IPs"
   - **Use different public IP**: ✅ Marca esto si estás usando Radmin VPN
   - **Public IP**: Ingresa `26.99.24.153` (tu IP de Radmin VPN)
3. **Click en "Start"** para iniciar el servidor
4. **Verifica** que veas logs en la pestaña "Logs" (ej: "Listening on 26.99.24.153:21126")
5. **Deja el servidor corriendo** (NO cierres esta ventana)

**Luego configura tu perfil para jugar:**

6. Ve a **"Join Server"** o al menú de perfiles
7. **Crea o edita un perfil**:
   ```
   Nombre: Servidor Local
   Server: 127.0.0.1
   Puerto: 21126
   Username: [Tu nombre]
   Password: [Tu contraseña]
   Adapter: Any adapter
   ```
8. **Guarda** y **selecciona este perfil**
9. **Click en "Launch"** para iniciar el juego

---

### 🔧 OPCIÓN B: Servidor Manual (Alternativa - NO RECOMENDADO)

**⚠️ ADVERTENCIA**: Si ejecutas el servidor desde la terminal (`cargo run`), usará la configuración por defecto que anuncia `127.0.0.1`. Para que funcione, tu perfil también debe usar `127.0.0.1` (NO `26.99.24.153`).

**Si prefieres ejecutar el servidor manualmente:**

1. En una **terminal de PowerShell** (fuera del launcher):
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   cargo run -p dedicated_server --release
   ```
2. **Deja el servidor corriendo** en esa terminal
3. En el launcher, ve a **"Join Server"** o al menú de perfiles
4. **Configura tu perfil**:
   - Server: `127.0.0.1` (NO `26.99.24.153`) ← Debe coincidir con la configuración del servidor
   - Adapter: `Any adapter`
5. **Click en "Launch"** para iniciar el juego

**Problema**: Si el cliente está en otra máquina, NO podrá conectarse porque `127.0.0.1` solo funciona localmente.

👉 Ver `DIFERENCIA_TERMINAL_VS_LAUNCHER.md` para entender por qué aparecen IPs diferentes.

---

### ⚡ Recomendación

**Usa la OPCIÓN A** (Server Management): Es más fácil porque todo está en una sola aplicación.

---

### ⚠️ IMPORTANTE: Orden de Ejecución

**El servidor DEBE estar corriendo ANTES de hacer "Launch"**:

1. ✅ Primero: Inicia el servidor ("Server Management" → Start)
2. ✅ Segundo: Verifica logs ("Listening on...")
3. ✅ Tercero: Configura perfil (Server: `127.0.0.1`)
4. ✅ Cuarto: Click "Launch"

**Si haces "Launch" sin el servidor corriendo**, el juego intentará conectarse a Uplay y dirá "Splinter Cell Online no está disponible".

**⚠️ IMPORTANTE**: La IP en tu perfil DEBE coincidir con la IP que está escuchando el servidor:
- Si el servidor escucha en `26.99.24.153` → Perfil usa `26.99.24.153`
- Si el servidor escucha en `0.0.0.0` (All IPs) → Perfil puede usar `127.0.0.1`

👉 Ver `SOLUCION_SERVIDOR_NO_CORRE.md` y `SOLUCION_IP_COINCIDENCIA.md` para más detalles.

---

# 👤 PARTE 2: CLIENTE

## Paso 1: Obtener el Launcher

### Opción A: Descargar Precompilado (Recomendado)

1. Ve a: https://github.com/unixoide/5th-echelon/releases
2. Descarga el último release
3. Extrae `launcher.exe`

### Opción B: Compilar (Si tienes el código)

```powershell
# Clonar repositorio
git clone https://github.com/unixoide/5th-echelon.git
cd 5th-echelon

# Compilar launcher
cargo build -p launcher --release

# El ejecutable está en:
# target\release\launcher.exe
```

---

## Paso 2: Instalar Radmin VPN

```powershell
# Descargar e instalar desde:
# https://www.radmin-vpn.com/
```

1. Instala Radmin VPN
2. Únete a la red `bl-aguipaiz` (el host te debe invitar)
3. Verifica conexión:
   ```powershell
   ping 26.99.24.153
   # Debe responder con éxito
   ```

---

## Paso 3: Encontrar la Carpeta del Juego

**Steam:**
1. Click derecho en "Splinter Cell Blacklist" → Propiedades
2. Archivos Locales → Explorar
3. Navega a: `src\SYSTEM\`

**Ruta típica:**
```
C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\
```

---

## Paso 4: Copiar Launcher a la Carpeta del Juego

```powershell
# Ajusta la ruta según tu instalación
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# Copiar launcher.exe ahí
Copy-Item "launcher.exe" -Destination "$gameDir\launcher.exe"
```

**Verificar** que `Blacklist_game.exe` y `launcher.exe` están en la misma carpeta:

```powershell
Test-Path "$gameDir\Blacklist_game.exe"
Test-Path "$gameDir\launcher.exe"
# Ambos deben retornar: True
```

---

## Paso 5: Ejecutar el Launcher (Cliente)

```powershell
cd "$gameDir"
.\launcher.exe
```

**✅ Si funciona**: Se abre el launcher sin errores

---

## Paso 6: Configurar Perfil en el Launcher (Cliente)

1. **Crea un nuevo perfil** en el launcher
2. **Configura así**:
   ```
   Nombre: Servidor del Host
   Server: 26.99.24.153
   Puerto: 21126
   Username: [Tu nombre - diferente al del host]
   Password: [Tu contraseña]
   Adapter: Any adapter
   ```
3. **Guarda** y **selecciona este perfil**
4. **Click en "Launch"** para iniciar el juego

---

# 🎮 PARTE 3: JUGAR

## Para el HOST:

1. ✅ Servidor corriendo (`cargo run -p dedicated_server`)
2. ✅ Launcher ejecutado desde `src\SYSTEM\`
3. ✅ Perfil configurado con `127.0.0.1`
4. ✅ Juego iniciado desde el launcher
5. ✅ Ve a Multiplayer → Coop
6. ✅ Crea sesión o espera a que el cliente se una

## Para el CLIENTE:

1. ✅ Radmin VPN conectado a `bl-aguipaiz`
2. ✅ Launcher ejecutado desde `src\SYSTEM\`
3. ✅ Perfil configurado con `26.99.24.153`
4. ✅ Juego iniciado desde el launcher
5. ✅ Ve a Multiplayer → Coop
6. ✅ Únete a la sesión del host

---

# ✅ Verificar que las Estadísticas Funcionan

## Mientras Juegas (Host):

En los **logs del servidor** deberías ver:

```
INFO: Player 1000 got a kill in session 1
INFO: Player 1000 died in session 1
```

Si ves estos mensajes, **las estadísticas se están guardando correctamente**.

## Después de Jugar (Host):

```powershell
# Ver eventos guardados
sqlite3 5th-echelon.db "SELECT event_type, COUNT(*) as count FROM game_events GROUP BY event_type;"

# Ver estadísticas por jugador
sqlite3 5th-echelon.db "SELECT u.username, cs.kills, cs.deaths, cs.detects FROM coop_statistics cs JOIN users u ON cs.user_id = u.id;"
```

---

# 📋 Resumen Rápido

## HOST - Comandos:

```powershell
# 1. Compilar launcher y servidor
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
cargo build -p launcher --release
cargo build -p dedicated_server --release

# 2. Copiar launcher y servidor a carpeta del juego
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
$projectDir = "C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon"
Copy-Item "$projectDir\target\release\launcher.exe" -Destination "$gameDir\launcher.exe" -Force
Copy-Item "$projectDir\target\release\dedicated_server.exe" -Destination "$gameDir\dedicated_server.exe" -Force

# 3. Ejecutar launcher
cd $gameDir
.\launcher.exe
```

**En el launcher:**
- **Opción A (Recomendada)**: Usa "Server Management" → Start (configura IP Radmin VPN)
- **Opción B**: Ejecuta `cargo run -p dedicated_server --release` en otra terminal
- **Perfil**: Server `127.0.0.1`, Puerto `21126`

## CLIENTE - Comandos:

```powershell
# 1. Copiar launcher a carpeta del juego
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Copy-Item "launcher.exe" -Destination "$gameDir\launcher.exe"

# 2. Ejecutar launcher
cd $gameDir
.\launcher.exe
```

**Configuración en launcher:**
- Server: `26.99.24.153` (IP Radmin VPN del host)
- Puerto: `21126`

---

# 🔧 Troubleshooting

## Launcher: "Game not found"

**Solución**: El launcher NO está en la carpeta correcta
- Debe estar en `src\SYSTEM\` junto a `Blacklist_game.exe`
- Ejecuta desde esa carpeta: `cd "ruta\a\src\SYSTEM"` y luego `.\launcher.exe`

## Host no puede conectarse / "Splinter Cell Online no está disponible"

**Solución**: 
1. **Servidor no corriendo**: Ve a "Server Management" → Click "Start" ANTES de "Launch"
2. **IP no coincide**: La IP en el perfil DEBE ser la misma que está escuchando el servidor
   - Si servidor escucha en `26.99.24.153` → Perfil usa `26.99.24.153`
   - Si servidor escucha en `0.0.0.0` (All IPs) → Perfil puede usar `127.0.0.1`
3. **"Address in Use" con All IPs**: Usa IP específica (`26.99.24.153`) en lugar de "All IPs"
4. Adapter: "Any adapter" (NO Radmin VPN específico)
- 👉 Ver `SOLUCION_SERVIDOR_NO_CORRE.md` y `SOLUCION_IP_COINCIDENCIA.md` para más detalles

## Cliente no puede conectarse

**Solución**: Verifica:
1. Radmin VPN conectado en ambos PCs
2. Ping funciona: `ping 26.99.24.153`
3. Servidor está corriendo en el host
4. Perfil usa: `26.99.24.153` (NO `127.0.0.1`)

## No se guardan estadísticas

**Solución**:
1. Verifica logs del servidor - deben mostrar "Player X got a kill"
2. Verifica que estás en sesión coop activa (no solo lobby)
3. Verifica base de datos después: `sqlite3 5th-echelon.db "SELECT COUNT(*) FROM game_events;"`

---

# 🎯 Checklist Final

## HOST:

- [ ] Launcher y servidor compilados
- [ ] Launcher y `dedicated_server.exe` copiados a `src\SYSTEM\` del juego
- [ ] Launcher ejecutado desde esa carpeta
- [ ] Servidor iniciado (Opción A: "Server Management" → Start, o Opción B: `cargo run`)
- [ ] Perfil configurado: Server `127.0.0.1`, Puerto `21126`
- [ ] Radmin VPN conectado
- [ ] IP compartida con el cliente: `26.99.24.153`

## CLIENTE:

- [ ] Launcher obtenido (descargado o compilado)
- [ ] Launcher copiado a `src\SYSTEM\` del juego
- [ ] Launcher ejecutado desde esa carpeta
- [ ] Radmin VPN instalado y conectado a `bl-aguipaiz`
- [ ] Perfil configurado: Server `26.99.24.153`, Puerto `21126`
- [ ] Ping al host funciona: `ping 26.99.24.153`

---

**¡Listo para jugar!** 🚀

Cuando juegues en coop, las estadísticas se guardarán automáticamente.

