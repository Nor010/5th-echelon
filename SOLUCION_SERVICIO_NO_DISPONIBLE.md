# 🔴 Solución: "El servicio de Splinter Cell Blacklist no está disponible"

**Problema**: El servidor está corriendo pero el juego dice "El servicio de Splinter Cell Blacklist no está disponible en este momento".

**Causa**: El juego NO puede conectarse al servidor de configuración (puerto 80) o los hooks no están inyectados correctamente.

---

## ✅ Solución Paso a Paso

### Paso 1: Verificar Archivo de Configuración del Juego

El juego guarda su configuración en:
```
%APPDATA%\5th-echelon\config.toml
```

**Ejecuta en PowerShell**:

```powershell
# Ver el contenido del archivo
Get-Content "$env:APPDATA\5th-echelon\config.toml"
```

**Debe tener**:
```toml
ConfigServer = "26.99.24.153"
ApiServer = "http://26.99.24.153:50051"
```

**Si tiene `127.0.0.1` o `localhost`**, **elimínalo** y reinicia el juego:

```powershell
# Eliminar archivo de configuración para que se regenere
Remove-Item "$env:APPDATA\5th-echelon\config.toml" -ErrorAction SilentlyContinue
```

---

### Paso 2: Verificar que el Juego se Inició desde el Launcher

**El juego DEBE iniciarse desde el launcher**, NO directamente.

**✅ CORRECTO**:
1. Abre el launcher
2. Selecciona tu perfil (Server: `26.99.24.153`)
3. Click "Launch"
4. El juego se abre automáticamente

**❌ INCORRECTO**:
1. Abrir `Blacklist_game.exe` directamente
2. Los hooks NO estarán inyectados
3. El juego intentará conectarse a Uplay

---

### Paso 3: Verificar Perfil del Launcher

Abre el launcher y verifica tu perfil:

1. **Server**: DEBE ser `26.99.24.153` (NO `127.0.0.1`)
2. **Adapter**: DEBE ser `Any adapter`
3. **Username** y **Password**: Los que creaste/registraste

**Si el Server dice `127.0.0.1`**, cámbialo a `26.99.24.153` y guarda.

---

### Paso 4: Probar Conexión HTTP al Servidor

**Ejecuta en PowerShell** (para verificar que el servidor responde):

```powershell
# Probar conexión al servidor de configuración
try {
    $response = Invoke-WebRequest -Uri "http://26.99.24.153/OnlineConfigService.svc/GetOnlineConfig" -UseBasicParsing -TimeoutSec 5
    Write-Host "✅ Conexión exitosa: $($response.StatusCode)" -ForegroundColor Green
    Write-Host "Contenido: $($response.Content.Substring(0, [Math]::Min(200, $response.Content.Length)))" -ForegroundColor Cyan
} catch {
    Write-Host "❌ Error de conexión: $_" -ForegroundColor Red
}
```

**Si falla**: El servidor no está respondiendo en el puerto 80 o hay un problema de red.

**Si funciona**: El servidor está bien, el problema es en el juego.

---

### Paso 5: Verificar que NO hay Dos Servidores Corriendo

Tienes dos procesos en el puerto 80, lo cual puede causar problemas:

```powershell
# Ver procesos en puerto 80
netstat -ano | findstr ":80 " | findstr "LISTENING"
```

**Si hay MÁS de un proceso** (además de tu `dedicated_server.exe`):

1. Identifica qué proceso es:
   ```powershell
   # Reemplaza [PID] con el número que veas
   Get-Process -Id [PID] | Select-Object Id, ProcessName, Path
   ```

2. Si NO es tu servidor, ciérralo:
   ```powershell
   taskkill /F /PID [PID]
   ```

3. Reinicia tu servidor

---

### Paso 6: Observar Logs del Servidor

Cuando abres el juego desde el launcher, **observa inmediatamente los logs del servidor**.

**Debes ver**:
```
INFO: GET request to /OnlineConfigService.svc/GetOnlineConfig
INFO: New client connected
INFO: LoginEx attempt by [usuario]
INFO: login successful for [usuario]
```

**Si NO ves estos mensajes**, el juego NO está intentando conectarse.

**Si ves ERRORES**, cópialos completos.

---

## 🔍 Diagnóstico Completo

### Test 1: Verificar Configuración del Juego

```powershell
# Ver configuración actual
Get-Content "$env:APPDATA\5th-echelon\config.toml"
```

**Resultado esperado**: `ConfigServer = "26.99.24.153"`

---

### Test 2: Probar Conexión HTTP

```powershell
Invoke-WebRequest -Uri "http://26.99.24.153/OnlineConfigService.svc/GetOnlineConfig" -UseBasicParsing
```

**Resultado esperado**: Status 200 OK con contenido XML

---

### Test 3: Verificar Puerto 80

```powershell
netstat -ano | findstr ":80 " | findstr "LISTENING"
```

**Resultado esperado**: Solo UN proceso (tu `dedicated_server.exe`)

---

### Test 4: Verificar que el Juego Está Usando los Hooks

Cuando abres el juego desde el launcher, deberías ver:

1. **Una ventana de consola negra** (opcional, si los hooks tienen logging)
2. **Mensajes en el servidor** cuando el juego intenta conectarse

**Si NO ves actividad en el servidor cuando abres el juego**, los hooks NO están inyectados.

---

## 🚨 Soluciones Comunes

### Solución 1: Eliminar Configuración Antigua

```powershell
# Eliminar configuración del juego
Remove-Item "$env:APPDATA\5th-echelon\config.toml" -ErrorAction SilentlyContinue

# Reiniciar el juego desde el launcher
# El juego creará un nuevo config.toml con las IPs correctas
```

---

### Solución 2: Verificar que el Launcher Está en la Carpeta Correcta

El launcher DEBE estar en:
```
C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\
```

Junto a `Blacklist_game.exe`.

**Verificar**:
```powershell
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Test-Path "launcher.exe"
Test-Path "Blacklist_game.exe"
```

**Ambos deben retornar**: `True`

---

### Solución 3: Cerrar Procesos Conflictuantes

Si hay dos procesos en el puerto 80:

```powershell
# Ver todos los procesos
netstat -ano | findstr ":80 " | findstr "LISTENING"

# Identificar cuál es tu servidor (debería ser el que acabas de iniciar)
# Cerrar el otro proceso
taskkill /F /PID [PID_DEL_OTRO_PROCESO]
```

---

## ✅ Checklist Final

Antes de intentar de nuevo:

- [ ] Servidor está corriendo (logs muestran "Listening on...")
- [ ] Solo UN proceso escucha en el puerto 80
- [ ] Perfil del launcher tiene Server: `26.99.24.153`
- [ ] Eliminaste `config.toml` viejo (si tenía `127.0.0.1`)
- [ ] El juego se inició desde el launcher (no directamente)
- [ ] La prueba HTTP funciona: `Invoke-WebRequest http://26.99.24.153/OnlineConfigService.svc/GetOnlineConfig`
- [ ] Los logs del servidor muestran actividad cuando abres el juego

---

## 📝 Información Necesaria

Si después de todo esto sigue sin funcionar, necesito:

1. **Contenido de `config.toml`**:
   ```powershell
   Get-Content "$env:APPDATA\5th-echelon\config.toml"
   ```

2. **Logs del servidor** desde que inicias el juego hasta que aparece el error

3. **Resultado del test HTTP**:
   ```powershell
   Invoke-WebRequest -Uri "http://26.99.24.153/OnlineConfigService.svc/GetOnlineConfig" -UseBasicParsing
   ```

4. **Procesos en puerto 80**:
   ```powershell
   netstat -ano | findstr ":80 " | findstr "LISTENING"
   ```

Con esta información podremos diagnosticar el problema exacto.

