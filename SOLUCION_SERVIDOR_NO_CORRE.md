# 🔴 Solución: "Splinter Cell Online no está disponible" + "Address in Use"

**Problema 1**: El juego dice "intentando conectar con uplay" y luego "Splinter Cell Online no está disponible"

**Problema 2**: Error "Address in Use" cuando seleccionas "All IPs" en Server Management

**Causa**: 
1. El servidor no está corriendo cuando inicias el juego, O
2. Los puertos están ocupados cuando intentas usar "All IPs", O
3. El perfil usa una IP diferente a la que está escuchando el servidor

---

## ✅ Solución Rápida

### 🔴 ERROR: "Address in Use" con "All IPs"

**Si obtienes "Address in Use" cuando seleccionas "All IPs"**, significa que los puertos están ocupados.

**Solución**: Usa una IP específica (Radmin VPN) en lugar de "All IPs":

1. En **"Server Management"**, selecciona: `26.99.24.153 (Radmin VPN)` (NO "All IPs")
2. Opcionalmente marca: **"Use different public IP"** y pon `26.99.24.153`
3. Click en **"Start"**
4. Verifica logs: Debe decir `Listening on 26.99.24.153:21126`

---

### ⚠️ IMPORTANTE: Coincidencia de IP

**El perfil en "Join Server" DEBE usar la MISMA IP que el servidor está escuchando:**

- ✅ Si el servidor escucha en `26.99.24.153` → Perfil usa `26.99.24.153`
- ✅ Si el servidor escucha en `0.0.0.0` (All IPs) → Perfil puede usar `127.0.0.1` o `26.99.24.153`

---

### PASO 1: Configurar Servidor (Corregido)

#### Opción A: Usar IP Específica (Recomendado si "All IPs" falla)

1. En el launcher, ve a **"Server Management"**
2. **Selecciona**: `26.99.24.153 (Radmin VPN)` (NO "All IPs")
3. Marca: **"Use different public IP"** y ingresa `26.99.24.153`
4. Click en **"Start"**
5. **Espera** a ver logs en la pestaña "Logs" que digan:
   ```
   Listening on 26.99.24.153:21126
   Listening on 26.99.24.153:21127
   Listening on 26.99.24.153:50051
   ```
6. **NO cierres** la ventana del launcher mientras juegas

#### Opción B: Arreglar "All IPs" (Si prefieres usar 127.0.0.1)

Si quieres usar "All IPs" para poder usar `127.0.0.1` en el perfil:

1. **Cierra** cualquier servidor que esté corriendo
2. Verifica que no hay procesos usando los puertos:
   ```powershell
   netstat -ano | Select-String "21126|21127|50051"
   ```
3. Si ves procesos, ciérralos o cambia de puerto
4. Luego intenta "All IPs" de nuevo

#### Opción C: Verificar Servidor Manual

Si ejecutaste el servidor manualmente con `cargo run`:

1. Abre la **terminal donde ejecutaste el servidor**
2. Debe mostrar:
   ```
   INFO Listening on 0.0.0.0:21126
   INFO Listening on 0.0.0.0:21127
   INFO Listening on 0.0.0.0:50051
   ```
3. Si no ves estos mensajes, **el servidor NO está corriendo**

---

## 🔍 Verificación Paso a Paso

### 1. Verificar que `dedicated_server.exe` existe

```powershell
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Test-Path "dedicated_server.exe"
```

**Debe retornar**: `True`

Si retorna `False`, copia el servidor:
```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
cargo build -p dedicated_server --release
Copy-Item "target\release\dedicated_server.exe" -Destination "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\dedicated_server.exe" -Force
```

---

### 2. Verificar Puertos (Opcional)

Abre **otra terminal de PowerShell** y ejecuta:

```powershell
netstat -an | Select-String "21126|21127|50051"
```

**Debes ver** algo como:
```
TCP    0.0.0.0:21126    0.0.0.0:0    LISTENING
TCP    0.0.0.0:21127    0.0.0.0:0    LISTENING
TCP    0.0.0.0:50051    0.0.0.0:0    LISTENING
```

Si **NO ves estos puertos**, el servidor NO está corriendo.

---

## 📋 Orden Correcto de Ejecución

### ❌ INCORRECTO (Causa el error):
1. Abrir launcher
2. Configurar perfil
3. Click "Launch" ← **Error: servidor no está corriendo**

### ✅ CORRECTO:
1. Abrir launcher
2. Ir a **"Server Management"**
3. Click **"Start"** ← **Servidor inicia**
4. Verificar logs (debe decir "Listening on...")
5. Ir a **"Join Server"** o menú de perfiles
6. Configurar perfil (Server: `127.0.0.1`)
7. Click **"Launch"** ← **Ahora sí funciona**

---

## 🎯 Configuración Correcta del Perfil

**La IP en el perfil DEBE coincidir con la IP que está escuchando el servidor:**

### Si el servidor escucha en `26.99.24.153` (Radmin VPN):

```
Profile Name: mainorlap (o el nombre que prefieras)
Server: 26.99.24.153  ← MISMA IP que el servidor
Username: mainorlap (o el que prefieras)
Password: [tu contraseña]
Adapter: Any adapter
```

### Si el servidor escucha en `0.0.0.0` (All IPs - sin errores):

```
Profile Name: mainorlap (o el nombre que prefieras)
Server: 127.0.0.1  ← Puedes usar localhost si All IPs funciona
Username: mainorlap (o el que prefieras)
Password: [tu contraseña]
Adapter: Any adapter
```

**⚠️ REGLA DE ORO**: 
- **HOST**: Si el servidor escucha en `X`, el perfil debe usar `X` o `127.0.0.1` (si All IPs funciona)
- **CLIENTE**: Siempre usa `26.99.24.153` (IP Radmin VPN del host)
- El **Adapter** debe ser "Any adapter" (NO Radmin VPN específico)

---

## 🔧 Troubleshooting

### Error: "Address in Use" con "All IPs"

**Causa**: Otro proceso está usando los puertos 21126, 21127, o 50051.

**Solución 1 (Recomendada)**: Usa IP específica en lugar de "All IPs"
- Selecciona `26.99.24.153 (Radmin VPN)` en Server Management
- Usa `26.99.24.153` en el perfil del host también

**Solución 2**: Libera los puertos
```powershell
# Ver qué proceso usa los puertos
netstat -ano | Select-String "21126|21127|50051"

# Cierra el proceso (reemplaza PID con el número que veas)
taskkill /F /PID [PID]
```

**Solución 3**: Reinicia el servidor
1. Click "Stop" en Server Management
2. Espera 5 segundos
3. Click "Start" de nuevo

---

### Error: "dedicated_server.exe not found"

**Solución**:
1. Compila el servidor: `cargo build -p dedicated_server --release`
2. Cópialo a la carpeta del juego (donde está `launcher.exe`)

---

### Error: Servidor no inicia en "Server Management"

**Solución**:
1. Verifica que `dedicated_server.exe` esté en la misma carpeta que `launcher.exe`
2. Intenta ejecutar el servidor manualmente:
   ```powershell
   cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   .\dedicated_server.exe --launcher
   ```

---

### Error: Servidor inicia pero el juego sigue sin conectar

**Verifica**:
1. El servidor está en "Logs" tab mostrando "Listening on..."
2. Tu perfil tiene `Server: 127.0.0.1` (NO otra IP)
3. No hay firewall bloqueando los puertos 21126, 21127, 50051

---

## ✅ Checklist Final

Antes de hacer "Launch":

- [ ] El servidor está corriendo (ver "Server Management" → Logs)
- [ ] Veo mensajes "Listening on..." en los logs
- [ ] Mi perfil tiene `Server: 127.0.0.1`
- [ ] Mi perfil tiene `Adapter: Any adapter`
- [ ] El launcher está abierto (no cerrado)

---

## 🎮 Flujo Completo Correcto

### Escenario A: Servidor en Radmin VPN IP (Recomendado si "All IPs" falla)

```
1. Abrir launcher.exe
   ↓
2. Ir a "Server Management"
   ↓
3. Seleccionar "26.99.24.153 (Radmin VPN)" (NO "All IPs")
   ↓
4. Marcar "Use different public IP" = 26.99.24.153
   ↓
5. Click "Start" → Ver logs "Listening on 26.99.24.153:21126"
   ↓
6. Ir a "Join Server" o menú de perfiles
   ↓
7. Crear/editar perfil: Server = 26.99.24.153 (MISMA IP)
   ↓
8. Seleccionar perfil
   ↓
9. Click "Launch" → Juego inicia y se conecta al servidor
```

### Escenario B: Servidor en "All IPs" (Si funciona sin errores)

```
1. Abrir launcher.exe
   ↓
2. Ir a "Server Management"
   ↓
3. Seleccionar "All IPs"
   ↓
4. Click "Start" → Ver logs "Listening on 0.0.0.0:21126"
   ↓
5. Ir a "Join Server" o menú de perfiles
   ↓
6. Crear/editar perfil: Server = 127.0.0.1 (o 26.99.24.153)
   ↓
7. Seleccionar perfil
   ↓
8. Click "Launch" → Juego inicia y se conecta al servidor local
```

---

**⚠️ RECUERDA**: El servidor debe estar **corriendo ANTES** de hacer "Launch". Si haces "Launch" sin el servidor, el juego intentará conectarse a Uplay y fallará.

---

## 🔍 Problema: Logs Muestran Conexión pero Juego Dice "No Disponible"

**Síntoma**: Los logs del servidor muestran conexiones exitosas, pero el juego dice "Splinter Cell Blacklist no está disponible en este momento".

**Causa más común**: El perfil del launcher usa una IP diferente a la que está escuchando el servidor.

### Verificación Rápida:

1. **Edita tu perfil** en el launcher:
   - **Server**: DEBE ser `26.99.24.153` (NO `127.0.0.1`)
   - **Adapter**: DEBE ser `Any adapter`

2. **Inicia el juego desde el launcher**:
   - ✅ Click "Launch" en el launcher (NO abras el juego directamente)
   - El juego debe iniciarse automáticamente desde el launcher

3. **Observa los logs del servidor**:
   - Cuando abres el juego, DEBERÍAS ver inmediatamente:
     ```
     INFO: New client connected
     INFO: LoginEx attempt by [tu_usuario]
     INFO: login successful for [tu_usuario]
     ```
   - Si NO ves estos mensajes, el juego NO está intentando conectarse

4. **Verifica el archivo de configuración** (si persiste el problema):
   - Ubicación: `%APPDATA%\5th-echelon\config.toml`
   - Debe tener: `ConfigServer = "26.99.24.153"` (NO `127.0.0.1`)

👉 Ver `VERIFICAR_CONEXION_JUEGO.md` para una guía completa de verificación.

