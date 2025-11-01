# 🔴 Solución: El Juego No Permite Crear Partidas Online

**Problema**: El servidor está corriendo, pero el juego no permite crear partidas online o dice que el servicio no está disponible.

**Causa probable**: El puerto 80 requiere privilegios de administrador y puede no estar escuchando correctamente.

---

## 🔍 Verificación Rápida

### Paso 1: Verificar si el puerto 80 está escuchando

Abre PowerShell como **Administrador** y ejecuta:

```powershell
netstat -ano | Select-String ":80 "
```

**Debes ver algo como**:
```
TCP    0.0.0.0:80    0.0.0.0:0    LISTENING    [PID]
```

**Si NO ves esto**, el puerto 80 NO está escuchando.

---

## ✅ Solución 1: Ejecutar el Servidor como Administrador

El puerto 80 requiere privilegios de administrador en Windows.

### Opción A: PowerShell como Administrador

1. **Cierra el servidor** (Ctrl+C si está corriendo)
2. **Abre PowerShell como Administrador**:
   - Click derecho en PowerShell
   - Selecciona "Ejecutar como administrador"
3. **Ejecuta el servidor**:
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   cargo run -p dedicated_server --release
   ```

4. **Verifica los logs**: Debe decir `Listening on 0.0.0.0:80` sin errores

---

### Opción B: Usar el Launcher (Puede Requerir Admin)

Si usas el launcher "Server Management", puede que también necesite privilegios:

1. **Cierra el launcher** (si está abierto)
2. **Abre PowerShell como Administrador**
3. **Ejecuta el launcher**:
   ```powershell
   cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   .\launcher.exe
   ```
4. **Inicia el servidor** desde "Server Management"

---

## ✅ Solución 2: Verificar Conexión al Servidor de Configuración

El juego verifica si el servicio online está disponible haciendo una petición HTTP al puerto 80.

### Desde PowerShell (como Admin):

```powershell
# Probar conexión al servidor de configuración
Invoke-WebRequest -Uri "http://26.99.24.153/OnlineConfigService.svc/GetOnlineConfig" -UseBasicParsing
```

**Si funciona**: Deberías ver una respuesta XML con la configuración.

**Si falla**: El puerto 80 no está escuchando o hay un error de conexión.

---

## 🔍 Verificar en los Logs del Servidor

Cuando inicias el juego, **observa los logs del servidor**. Deberías ver:

```
INFO: GET request to /OnlineConfigService.svc/GetOnlineConfig
```

**Si NO ves esta línea**, el juego NO está intentando conectarse al servidor de configuración.

**Si ves un ERROR**, copia el mensaje completo.

---

## 🔧 Solución 3: Verificar que el Juego está Conectado

### Verificar en los logs del servidor:

Cuando abres el juego desde el launcher, deberías ver inmediatamente:

```
INFO: New client connected
INFO: LoginEx attempt by [tu_usuario]
INFO: login successful for [tu_usuario]
```

**Si NO ves estos mensajes**, el juego NO se está conectando al servidor.

**Posibles causas**:
1. El perfil del launcher tiene la IP incorrecta
2. El juego no se inició desde el launcher
3. Los hooks no están inyectados

---

## 🔍 Solución 4: Verificar Archivo de Configuración del Juego

El juego guarda configuración en:

```
%APPDATA%\5th-echelon\config.toml
```

Verifica que tenga:

```toml
ConfigServer = "26.99.24.153"
ApiServer = "http://26.99.24.153:50051"
```

**Si tiene `127.0.0.1` o `localhost`**, cámbialo a `26.99.24.153`.

---

## 🎯 Pasos de Diagnóstico Completo

### 1. Verificar Servidor:

```powershell
# Como Administrador
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
cargo run -p dedicated_server --release
```

**Busca en los logs**:
- ✅ `Listening on 0.0.0.0:80` (sin errores)
- ✅ `Listening on 0.0.0.0:21126`
- ✅ `Listening on 0.0.0.0:21127`

### 2. Verificar Puerto 80:

```powershell
# Como Administrador
netstat -ano | Select-String ":80 "
```

**Debe mostrar**: `TCP    0.0.0.0:80    0.0.0.0:0    LISTENING`

### 3. Probar Conexión HTTP:

```powershell
# Como Administrador
Invoke-WebRequest -Uri "http://26.99.24.153/OnlineConfigService.svc/GetOnlineConfig" -UseBasicParsing
```

**Debe retornar**: Status 200 OK con XML

### 4. Iniciar Juego desde Launcher:

- Perfil configurado con Server: `26.99.24.153`
- Click "Launch"

### 5. Observar Logs del Servidor:

**Cuando abres el juego**, deberías ver:
- Conexión del cliente
- Login exitoso
- Peticiones HTTP al puerto 80

---

## 🚨 Si Nada Funciona

1. **Verifica que NO hay otro proceso usando el puerto 80**:
   ```powershell
   # Como Administrador
   netstat -ano | Select-String ":80 "
   # Si ves un PID diferente, ciérralo o cambia de puerto
   ```

2. **Intenta cambiar el puerto a 8080** (no requiere admin):
   - Modifica `service.toml`: `listen = "0.0.0.0:8080"`
   - Pero el juego espera puerto 80, así que necesitarías redirección

3. **Verifica el firewall de Windows**:
   - Permite los puertos 80, 21126, 21127, 50051
   - O deshabilita temporalmente el firewall

---

## ✅ Resumen

**El problema más común**: El puerto 80 requiere privilegios de administrador.

**Solución**: Ejecuta el servidor (o PowerShell) como Administrador.

**Verificación**: 
- `netstat -ano | Select-String ":80 "` debe mostrar LISTENING
- Los logs del servidor deben mostrar `Listening on 0.0.0.0:80` sin errores

---

## 📝 Nota sobre el Puerto 80

El juego **espera** que el servidor de configuración esté en el puerto 80. Si no está ahí, el juego no puede verificar que el servicio online está disponible y no permite crear partidas.

**Alternativa**: Puedes configurar redirección de puertos o usar un proxy, pero es más complicado. La solución más simple es ejecutar el servidor como administrador.

