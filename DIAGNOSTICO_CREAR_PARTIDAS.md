# 🔍 Diagnóstico: No Puede Crear Partidas Online

**Problema**: El servidor está corriendo pero el juego no permite crear partidas online.

---

## ✅ Paso 1: Verificar que el Juego está Completamente Conectado

### A. Observar Logs del Servidor Cuando Abres el Juego

Cuando inicias el juego desde el launcher, **observa los logs del servidor**. Debes ver:

```
INFO: New client connected
INFO: LoginEx attempt by [tu_usuario]
INFO: login successful for [tu_usuario]
```

**Si NO ves estos mensajes**, el juego NO se está conectando al servidor.

---

### B. Verificar que el Juego está en "Online Mode"

1. Abre el juego desde el launcher
2. En el menú principal, **verifica que puedes ver opciones de "Online" o "Multiplayer"**
3. Si ves un mensaje como "Splinter Cell Online no está disponible", el juego NO está conectado

---

## ✅ Paso 2: Verificar Intento de Crear Sesión

### Observar Logs Cuando Intentas Crear Partida

1. Con el juego abierto y en modo online
2. Intenta crear una partida coop o buscar amigos
3. **Inmediatamente observa los logs del servidor**

**Debes ver**:
```
INFO: Client creates session: ...
```

**Si NO ves este mensaje**, el juego NO está intentando crear la sesión o no está conectado al servidor correcto.

---

## ✅ Paso 3: Verificar Autenticación Completa

El juego necesita estar completamente autenticado en el servidor "Secure" (puerto 21127), no solo en el "Auth" (puerto 21126).

### Verificar en los Logs:

Debes ver **DOS tipos de conexiones**:

1. **Autenticación inicial** (puerto 21126):
   ```
   INFO: LoginEx attempt by [usuario]
   INFO: login successful for [usuario]
   ```

2. **Conexión Secure** (puerto 21127):
   ```
   INFO: New client connected (en el servidor secure)
   ```

**Si solo ves la primera**, el juego no se conectó al servidor Secure, que es donde se crean las sesiones.

---

## ✅ Paso 4: Verificar Configuración del Perfil

### El Perfil del Launcher DEBE tener:

```
Server: 26.99.24.153
Adapter: Any adapter
Username: [tu usuario]
Password: [tu contraseña]
```

**Si el Server dice `127.0.0.1`**, cámbialo a `26.99.24.153`.

---

## ✅ Paso 5: Verificar Archivo de Configuración del Juego

### Ubicación:
```
%APPDATA%\5th-echelon\config.toml
```

### Debe tener:
```toml
ConfigServer = "26.99.24.153"
ApiServer = "http://26.99.24.153:50051"
```

**Si tiene `127.0.0.1`**, elimínalo y reinicia el juego:
```powershell
Remove-Item "$env:APPDATA\5th-echelon\config.toml" -ErrorAction SilentlyContinue
```

---

## 🔍 Verificaciones Adicionales

### Verificar que el Servidor Secure está Escuchando:

```powershell
netstat -ano | findstr ":21127"
```

**Debe mostrar**: `TCP    0.0.0.0:21127    0.0.0.0:0    LISTENING`

---

### Verificar Conexiones Activas:

```powershell
netstat -ano | findstr "21126\|21127" | findstr "ESTABLISHED"
```

Cuando el juego está conectado, **debes ver conexiones ESTABLISHED** a estos puertos.

---

## 🚨 Problemas Comunes

### Problema 1: El juego dice "Splinter Cell Online no está disponible"

**Causa**: El juego no se conectó al servidor de configuración (puerto 80)

**Solución**:
1. Verifica que el servidor está corriendo
2. Verifica que el puerto 80 está escuchando: `netstat -ano | findstr ":80 "`
3. Verifica que el perfil usa la IP correcta: `26.99.24.153`

---

### Problema 2: El juego se conecta pero no permite crear partidas

**Causa**: El juego no se conectó al servidor Secure (puerto 21127)

**Verificación**:
1. Observa los logs del servidor cuando intentas crear partida
2. Si NO ves "Client creates session", el juego no está conectado al Secure
3. Verifica que el servidor Secure está escuchando: `netstat -ano | findstr ":21127"`

**Solución**:
1. Reinicia el juego completamente (ciérralo y vuelve a abrir desde el launcher)
2. Verifica que puedes ver el menú de online sin errores
3. Intenta crear partida nuevamente

---

### Problema 3: Los logs muestran login pero no se crean sesiones

**Causa**: El juego puede estar conectado solo al Auth pero no al Secure

**Verificación**:
- En los logs, busca si hay conexiones al puerto 21127 (Secure)
- Si solo ves actividad en 21126 (Auth), hay un problema de conexión

**Solución**:
1. Cierra el juego completamente
2. Espera 5 segundos
3. Reinicia el juego desde el launcher
4. Observa los logs para ver ambas conexiones (Auth y Secure)

---

## 📋 Checklist Completo

Antes de reportar el problema, verifica:

- [ ] Servidor está corriendo (logs muestran "Listening on...")
- [ ] Puerto 80 está escuchando: `netstat -ano | findstr ":80 "`
- [ ] Puerto 21126 está escuchando: `netstat -ano | findstr ":21126"`
- [ ] Puerto 21127 está escuchando: `netstat -ano | findstr ":21127"`
- [ ] Perfil del launcher tiene Server: `26.99.24.153`
- [ ] Juego se inició desde el launcher (no directamente)
- [ ] Logs muestran "login successful" cuando abres el juego
- [ ] Logs muestran "New client connected" en el Secure cuando intentas crear partida
- [ ] Logs muestran "Client creates session" cuando intentas crear partida

---

## 🔧 Si Nada Funciona

1. **Captura los logs completos**:
   - Abre el juego desde el launcher
   - Intenta crear una partida
   - Copia TODOS los mensajes del servidor desde que abriste el juego hasta que intentaste crear la partida

2. **Verifica el archivo `config.toml` del juego**:
   ```powershell
   Get-Content "$env:APPDATA\5th-echelon\config.toml"
   ```

3. **Verifica las conexiones de red**:
   ```powershell
   netstat -ano | findstr "21126\|21127" | findstr "ESTABLISHED"
   ```

Con esta información podremos diagnosticar el problema exacto.

