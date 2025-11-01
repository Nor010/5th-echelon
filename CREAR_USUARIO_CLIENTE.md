# 👥 Cómo Crear un Segundo Usuario para Probar Coop

## 🎯 Situación

Tienes:
- ✅ 2 computadoras con el juego instalado
- ✅ 1 cuenta de Ubisoft
- ❌ Necesitas 2 usuarios diferentes para probar coop

**Solución**: El servidor maneja usuarios **locales**, no requiere cuentas reales de Ubisoft.

---

## ✅ Método 1: Registrar desde el Launcher (Más Fácil)

### En la Computadora Cliente:

1. **Ejecuta el launcher** en la computadora cliente:
   ```powershell
   cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   .\launcher.exe
   ```

2. **Ve a "Join Server"** o crea un nuevo perfil

3. **En el perfil, configura**:
   - **Server**: `26.99.24.153` (IP del servidor en Radmin VPN)
   - **Api Server**: `26.99.24.153:50051` (IP del servidor + puerto del API)
   - **Username**: `jugador2` (o cualquier nombre diferente)
   - **Password**: `password123` (o cualquier contraseña)

4. **Guarda** el perfil

5. **Selecciona** el perfil y haz click en "Launch"

6. **Si el usuario no existe**, el launcher te preguntará:
   ```
   User does not exist. Do you want to try to register?
   ```

7. **Haz click en "Yes"** - El launcher registrará automáticamente el nuevo usuario

8. **Espera** a que aparezca "Successfully registered"

9. **Ahora puedes iniciar el juego** desde el launcher

---

## ⚠️ Problemas Comunes y Soluciones

### Problema 1: El botón "Launch" no inicia el juego

**Síntomas**:
- Haces click en "Launch"
- El usuario se registra correctamente (lo ves en "Server Management" del host)
- Pero el juego no se inicia

**Causas posibles**:
1. **El launcher hace una prueba de login antes de iniciar** - Si la prueba falla, no inicia el juego. El launcher prueba:
   - Conexión al servidor de configuración (`test_cfg_server`)
   - Login al API (`test_login`)
   - Login a Quazal (`test_quazal_login`)
   Si alguna de estas pruebas falla, el juego NO se inicia.
2. **El ejecutable no se encuentra** - Verifica que `Blacklist_game.exe` existe en la carpeta
3. **Error silencioso al ejecutar** - El proceso puede estar fallando sin mostrar error

**Soluciones**:

#### Solución A: Verificar que el juego está en la ubicación correcta

```powershell
# En la computadora cliente, verifica:
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Test-Path "Blacklist_game.exe"
# Debe retornar: True
```

Si retorna `False`, el juego no está instalado correctamente o el launcher no está en la carpeta correcta.

#### Solución B: Ejecutar el juego manualmente (temporal)

Si el launcher no inicia el juego, puedes ejecutarlo manualmente:

1. **Configura el perfil en el launcher** y guarda (esto genera `config.toml`)
2. **Ejecuta el juego directamente**:
   ```powershell
   cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   .\Blacklist_game.exe
   ```
3. El juego debería usar el `config.toml` generado por el launcher

**Nota**: Esto es solo temporal para probar. Idealmente el launcher debería iniciarlo automáticamente.

#### Solución C: Verificar logs del launcher

Si ejecutas el launcher desde PowerShell, deberías ver logs como:

```
INFO: Launching jugador2 with DirectX 9
INFO: Found target dir ...
```

Si ves errores, esos te dirán qué está fallando.

**Importante**: Si el botón "Launch" no hace nada, verifica:

1. **¿Aparece algún mensaje de error en el launcher?**
   - El launcher puede mostrar errores de conexión o login en la interfaz
   - Busca mensajes en rojo o ventanas de error

2. **¿El botón "Launch" se desactiva después de hacer click?**
   - Esto significa que el launcher está haciendo el test de login
   - Espera a que termine (puede tardar unos segundos)
   - Si falla, el botón se reactivará y deberías ver un error

3. **Verifica la configuración del perfil**:
   - **Server** debe ser la IP correcta: `26.99.24.153` (o la IP del servidor)
   - **Api Server** debe ser: `26.99.24.153:50051` (o `[IP]:50051`)
   - **Username** y **Password** deben ser correctos
   - **Adapter** debe estar seleccionado (no puede estar vacío)

4. **Verifica que el servidor está corriendo** en el host antes de hacer click en "Launch"

---

### Problema 2: El juego abre Ubisoft Connect

**Síntomas**:
- Al ejecutar el juego (desde el launcher o manualmente)
- Se abre la ventana de Ubisoft Connect pidiendo iniciar sesión
- No puedes jugar sin cuenta de Ubisoft

**Causa**:
- Los hooks (`uplay_r1_loader.dll`) no están funcionando correctamente
- El juego no está usando el DLL inyectado
- El DLL no está presente o es la versión incorrecta

**Soluciones**:

#### Solución A: Verificar que `uplay_r1_loader.dll` existe

```powershell
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Test-Path "uplay_r1_loader.dll"
# Debe retornar: True
```

Si retorna `False`, el DLL no está instalado. Usa el launcher compilado con `embed-dll` (ver `COMPILAR_LAUNCHER_CON_DLL.md`).

#### Solución B: Verificar versión del DLL en el launcher

1. Abre el launcher
2. Busca en la parte superior: `Installed DLL Version: [número]`
3. Si muestra `0.0.0`, el DLL no se desplegó correctamente

**Solución**:
- Recompila el launcher con `embed-dll`:
  ```powershell
  cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
  cargo build -p launcher --release --features embed-dll
  ```
- Copia el launcher a la carpeta del juego
- Ejecuta el launcher una vez para que despliegue el DLL

#### Solución C: Verificar `config.toml`

El archivo `%APPDATA%\5th-echelon\config.toml` debe existir y tener la configuración correcta:

```powershell
Get-Content "$env:APPDATA\5th-echelon\config.toml"
```

Debe contener:
```toml
[user]
username = "jugador2"
password = "password123"

[networking]
adapter = "..."

[config_server]
address = "26.99.24.153:21126"
```

#### Solución D: Diagnóstico Completo (Hacer en el Cliente)

Si el juego abre Ubisoft Connect, ejecuta estos comandos en PowerShell en la computadora cliente:

```powershell
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# 1. Verificar que los archivos existen
Write-Host "=== Verificación de Archivos ===" -ForegroundColor Cyan
Write-Host "Blacklist_game.exe: $(Test-Path 'Blacklist_game.exe')" -ForegroundColor $(if (Test-Path 'Blacklist_game.exe') {'Green'} else {'Red'})
Write-Host "launcher.exe: $(Test-Path 'launcher.exe')" -ForegroundColor $(if (Test-Path 'launcher.exe') {'Green'} else {'Red'})
Write-Host "uplay_r1_loader.dll: $(Test-Path 'uplay_r1_loader.dll')" -ForegroundColor $(if (Test-Path 'uplay_r1_loader.dll') {'Green'} else {'Red'})
Write-Host "uplay_r1_loader.orig.dll: $(Test-Path 'uplay_r1_loader.orig.dll')" -ForegroundColor $(if (Test-Path 'uplay_r1_loader.orig.dll') {'Green'} else {'Yellow'})
Write-Host ""

# 2. Verificar tamaño del DLL (el DLL con hooks debería ser ~2-5 MB)
Write-Host "=== Información del DLL ===" -ForegroundColor Cyan
if (Test-Path 'uplay_r1_loader.dll') {
    $dll = Get-Item 'uplay_r1_loader.dll'
    Write-Host "Tamaño: $($dll.Length) bytes" -ForegroundColor White
    Write-Host "Última modificación: $($dll.LastWriteTime)" -ForegroundColor White
} else {
    Write-Host "❌ uplay_r1_loader.dll NO EXISTE" -ForegroundColor Red
    Write-Host "Esto es el problema principal. El juego no puede cargar los hooks." -ForegroundColor Yellow
}
Write-Host ""

# 3. Verificar config.toml
Write-Host "=== Verificación de config.toml ===" -ForegroundColor Cyan
$configPath = "$env:APPDATA\5th-echelon\config.toml"
if (Test-Path $configPath) {
    Write-Host "✅ config.toml existe" -ForegroundColor Green
    Write-Host "Contenido:" -ForegroundColor White
    Get-Content $configPath | Select-Object -First 10
} else {
    Write-Host "❌ config.toml NO EXISTE" -ForegroundColor Red
    Write-Host "El launcher necesita generar este archivo antes de ejecutar el juego." -ForegroundColor Yellow
}
```

**Análisis de Resultados**:

- **Si `uplay_r1_loader.dll` NO existe**: El launcher no lo desplegó o no está compilado con `embed-dll`
  - **Solución**: Recompila el launcher con `embed-dll` (ver Solución B)

- **Si `uplay_r1_loader.dll` existe pero el tamaño es muy pequeño (< 500 KB)**: Probablemente es el DLL original de Ubisoft, no el que tiene los hooks
  - **Solución**: El launcher necesita desplegarlo (ver Solución B)

- **Si `config.toml` NO existe**: El launcher no ha generado la configuración
  - **Solución**: Abre el launcher, configura el perfil y guárdalo ANTES de ejecutar el juego

#### Solución E: Proceso Completo en el Cliente (Desde Cero)

1. **Compilar el launcher con DLL embebido** (en el host o donde tengas el código):
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   cargo build -p launcher --release --features embed-dll
   ```

2. **Copiar el launcher al cliente**:
   ```powershell
   # En el cliente
   $gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   # Copia launcher.exe desde el host a esta ubicación
   ```

3. **Ejecutar el launcher en el cliente** (primera vez):
   - El launcher desplegará automáticamente `uplay_r1_loader.dll`

4. **Configurar perfil en el launcher**:
   - Server: `26.99.24.153`
   - Api Server: `26.99.24.153:50051`
   - Username: `jugador2`
   - Password: `password123`
   - Guarda el perfil

5. **Verificar que el DLL se desplegó**:
   - En el launcher, debe mostrar "Installed DLL Version: [número]" (NO `0.0.0`)

6. **AHORA ejecuta el juego** desde el launcher (o manualmente, el DLL ya debería estar cargado)

#### Solución F: Desactivar Ubisoft Connect temporalmente (ÚLTIMA OPCIÓN)

**⚠️ Advertencia**: Esto es una solución temporal y puede causar otros problemas.

**Solo si los hooks NO funcionan después de todas las soluciones anteriores**:

1. Cierra Ubisoft Connect si está corriendo
2. Renombra temporalmente la carpeta de Ubisoft Connect:
   ```powershell
   Rename-Item "C:\Program Files (x86)\Ubisoft\Ubisoft Game Launcher" -NewName "Ubisoft Game Launcher.backup"
   ```
3. Ejecuta el juego
4. **Después de probar**, restaura el nombre:
   ```powershell
   Rename-Item "C:\Program Files (x86)\Ubisoft\Ubisoft Game Launcher.backup" -NewName "Ubisoft Game Launcher"
   ```

**Mejor solución**: Asegúrate de que los hooks funcionan correctamente (Soluciones A, B, D, E).

---

### Problema 3: El launcher no encuentra el juego

**Síntomas**:
- Error: "Game not found. Try to place the launcher in the games folder."

**Solución**:
1. Asegúrate de que el launcher está en: `...\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\launcher.exe`
2. Verifica que `Blacklist_game.exe` está en la misma carpeta
3. Si el juego está en otra ubicación, copia el launcher ahí

---

## ✅ Método 2: Registrar Directamente en la Base de Datos (Manual)

### Opción A: Usando SQLite Directamente

**En la computadora del Host** (donde está la base de datos):

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Abrir SQLite
sqlite3 5th-echelon.db
```

Dentro de SQLite, ejecuta:

```sql
-- NOTA: Este método requiere generar el hash de la contraseña manualmente
-- Es más fácil usar el Método 1 (Launcher) o el Método 2B (Script)
```

**Mejor opción**: Usa el script de PowerShell de abajo.

---

### Opción B: Usando Script de PowerShell (Recomendado)

Crea un script `crear_usuario.ps1` en el proyecto:

```powershell
# Script para crear usuario manualmente
# Uso: .\crear_usuario.ps1 jugador2 password123
```

O usa el script que creo abajo.

---

## ✅ Método 3: Usando gRPC API (Desde Cliente)

Si tienes `grpcurl` instalado, puedes registrar desde la computadora cliente:

```powershell
grpcurl -plaintext -d '{
  "username": "jugador2",
  "password": "password123",
  "ubi_id": "jugador2"
}' 26.99.24.153:50051 users.Users/Register
```

---

## 🚀 Guía Paso a Paso Completa

### Paso 1: Preparar el Host

1. **Inicia el servidor**:
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   cargo run -p dedicated_server --release
   ```

2. **Deja el servidor corriendo**

---

### Paso 2: Preparar el Cliente

1. **Copia el launcher** a la computadora cliente:
   - Copia `launcher.exe` desde `target\release\launcher.exe` 
   - Pega en `C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\launcher.exe`

2. **Configura Radmin VPN**:
   - Asegúrate de estar en la misma red Radmin VPN
   - Anota la IP del servidor (ej: `26.99.24.153`)

---

### Paso 3: Crear Usuario en el Cliente

**Usa el Método 1 (Launcher)** - Es el más fácil:

1. Abre el launcher en la computadora cliente
2. Crea un perfil con:
   - **Server**: `26.99.24.153`
   - **Api Server**: `26.99.24.153:50051`
   - **Username**: `jugador2` (diferente al del host)
   - **Password**: `password123`
3. Guarda y selecciona el perfil
4. Click "Launch"
5. Si aparece "User does not exist", click "Yes" para registrar
6. Espera "Successfully registered"

---

### Paso 4: Verificar que Ambos Usuarios Existen

**En el Host**, consulta la base de datos:

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
sqlite3 5th-echelon.db "SELECT id, username, ubi_id FROM users;"
```

Deberías ver:
```
1|mainorhost|mainorhost
2|jugador2|jugador2
```

---

### Paso 5: Probar Coop

1. **En el Host**: Inicia el juego desde el launcher con tu usuario (`mainorhost`)
2. **En el Cliente**: Inicia el juego desde el launcher con el segundo usuario (`jugador2`)
3. **Crea una sesión coop** desde el host
4. **Invita al jugador2** o que se una desde el cliente
5. **Inicia una misión coop**
6. **Juega y observa los logs del servidor** para ver eventos de tracking

---

## 📝 Script PowerShell para Crear Usuario (Alternativa)

Si prefieres crear el usuario manualmente, usa este script:

```powershell
# crear_usuario.ps1
# Uso: .\crear_usuario.ps1 jugador2 password123

param(
    [Parameter(Mandatory=$true)]
    [string]$Username,
    
    [Parameter(Mandatory=$true)]
    [string]$Password
)

$projectDir = "C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon"
$dbPath = Join-Path $projectDir "5th-echelon.db"

Write-Host "⚠️  NOTA: Este script requiere generar el hash de la contraseña con Argon2" -ForegroundColor Yellow
Write-Host "Es más fácil usar el launcher para registrar (Método 1)" -ForegroundColor Yellow
Write-Host ""
Write-Host "Username: $Username" -ForegroundColor Cyan
Write-Host "Password: $Password" -ForegroundColor Cyan
Write-Host ""
Write-Host "Por ahora, usa el launcher para registrar el usuario automáticamente." -ForegroundColor Green
```

**Mejor**: Usa el Método 1 (Launcher), es más simple y seguro.

---

## ✅ Resumen Rápido

1. **Host**: Usuario `mainorhost` (ya lo tienes)
2. **Cliente**: Abre el launcher → Crea perfil con username `jugador2` → Click "Launch" → "Yes" para registrar
3. **Ambos usuarios** pueden jugar simultáneamente porque son usuarios locales del servidor
4. **No necesitas** cuentas reales de Ubisoft

---

## 🔍 Verificar Usuarios Registrados

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
sqlite3 5th-echelon.db "SELECT id, username FROM users ORDER BY id;"
```

Deberías ver ambos usuarios listados.

---

**¡Listo!** Ahora puedes probar coop con dos usuarios diferentes sin necesidad de dos cuentas de Ubisoft. 🎮

