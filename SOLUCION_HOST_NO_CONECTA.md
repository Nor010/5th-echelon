# 🔧 Solución: Host No Puede Conectarse Online

## 📋 El Problema

- ✅ **Cliente puede conectarse** - Funciona correctamente
- ❌ **Host NO puede conectarse** - Configuración incorrecta

**Causa común**: El host está usando la IP de Radmin VPN (`26.99.24.153`) en lugar de `127.0.0.1` (localhost).

---

## ✅ Solución: Configurar Perfil Correcto para el Host

### Regla General:

- **HOST (tu PC)**: Debe usar `127.0.0.1` o `localhost` (conectarse a su propio servidor local)
- **CLIENTE (tu amigo)**: Debe usar `26.99.24.153` (conectarse al servidor del host a través de Radmin VPN)

---

## 🖥️ Pasos para Arreglar el Host

### Paso 1: Abrir el Launcher del Host

1. Abre el launcher desde la carpeta del juego
2. Deberías ver la interfaz principal

### Paso 2: Crear o Editar Perfil

1. **Ve a la sección de perfiles** o configuración de servidor
2. **Crea un nuevo perfil** o **edita el existente**:
   
   **Configuración para el HOST:**
   - **Nombre**: `Servidor Local` o `Localhost`
   - **Server/IP**: `127.0.0.1` (¡IMPORTANTE! No uses la IP de Radmin VPN)
   - **Puerto**: `21126`
   - **Username**: Crea un usuario (ej: `HostPlayer1`)
   - **Password**: Una contraseña
   - **Adapter**: Puedes dejarlo en "Any adapter" o seleccionar tu adaptador de red principal (NO Radmin VPN)

3. **Guarda el perfil**

### Paso 3: Seleccionar el Perfil Correcto

1. **Selecciona el perfil** que acabas de crear/editar (el que tiene `127.0.0.1`)
2. **NO uses** el perfil que tiene `26.99.24.153` (ese es para el cliente)

### Paso 4: Conectarse

1. Con el perfil correcto seleccionado (`127.0.0.1`)
2. Haz click en **"Launch"** o **"Join Server"**
3. Debería conectarse correctamente

---

## 📝 Resumen de Configuración

### Perfil del HOST:
```
Nombre: Servidor Local
Server: 127.0.0.1
Puerto: 21126
Username: [Tu nombre]
Password: [Tu contraseña]
Adapter: Any adapter (o tu adaptador principal)
```

### Perfil del CLIENTE:
```
Nombre: Servidor del Host
Server: 26.99.24.153
Puerto: 21126
Username: [Nombre del cliente]
Password: [Su contraseña]
Adapter: Any adapter
```

---

## 🔍 Verificación

### Host Debe Verificar:

1. **Servidor ejecutándose**: En PowerShell deberías ver `Listening on 0.0.0.0:21126`
2. **Perfil correcto**: El perfil en el launcher usa `127.0.0.1`
3. **Conectarse**: Debería funcionar sin problemas

### Si Aún No Funciona:

#### Problema 1: El servidor no está corriendo
**Solución**: Asegúrate de que `cargo run -p dedicated_server` está ejecutándose

#### Problema 2: Puerto bloqueado
**Solución**: 
```powershell
# Verificar que el puerto está escuchando
Test-NetConnection -ComputerName 127.0.0.1 -Port 21126
```
Debería mostrar `TcpTestSucceeded : True`

#### Problema 3: Adaptador incorrecto
**Solución**: En el launcher, intenta cambiar el adaptador:
- Si tienes "Radmin VPN" seleccionado, cámbialo a "Any adapter" o tu adaptador principal
- El adaptador Radmin VPN puede causar problemas si lo usas para conectarte a localhost

---

## 🎯 Configuración Correcta por Rol

### HOST (Tu PC):
```
┌─────────────────────────────────┐
│ Perfil: Servidor Local          │
│ Server: 127.0.0.1               │
│ Puerto: 21126                   │
│ Adapter: Any adapter            │
└─────────────────────────────────┘
        ↓ Conecta a
┌─────────────────────────────────┐
│ Servidor Local (cargo run)      │
│ Listening on 0.0.0.0:21126      │
└─────────────────────────────────┘
```

### CLIENTE (Tu Amigo):
```
┌─────────────────────────────────┐
│ Perfil: Servidor del Host       │
│ Server: 26.99.24.153            │
│ Puerto: 21126                   │
│ Adapter: Any adapter            │
└─────────────────────────────────┘
        ↓ Conecta a través de Radmin VPN
┌─────────────────────────────────┐
│ Servidor del Host               │
│ IP: 26.99.24.153:21126          │
└─────────────────────────────────┘
```

---

## ⚠️ Errores Comunes

### Error: "Cannot connect to server"

**Si eres el HOST:**
- Verifica que el servidor está corriendo (`cargo run -p dedicated_server`)
- Verifica que el perfil usa `127.0.0.1` (NO `26.99.24.153`)
- Verifica que el adaptador no está en Radmin VPN

**Si eres el CLIENTE:**
- Verifica que Radmin VPN está conectado
- Verifica que puedes hacer ping: `ping 26.99.24.153`
- Verifica que el perfil usa `26.99.24.153` (NO `127.0.0.1`)

### Error: "Timeout" o "Connection refused"

**Host:**
- El servidor no está corriendo → Inicia `cargo run -p dedicated_server`
- Puerto incorrecto → Verifica que es `21126`

**Cliente:**
- Radmin VPN no conectado → Conéctate a `bl-aguipaiz`
- Firewall bloqueando → Configura el firewall del host
- IP incorrecta → Verifica que es `26.99.24.153`

---

## ✅ Checklist Final

### Host:
- [ ] Servidor ejecutándose (`cargo run -p dedicated_server`)
- [ ] Perfil en launcher usa `127.0.0.1`
- [ ] Adapter configurado correctamente (no Radmin VPN)
- [ ] Puede conectarse al servidor local

### Cliente:
- [ ] Radmin VPN conectado a `bl-aguipaiz`
- [ ] Perfil en launcher usa `26.99.24.153`
- [ ] Puede hacer ping al host: `ping 26.99.24.153`
- [ ] Puede conectarse al servidor del host

---

**La clave**: El host usa `127.0.0.1`, el cliente usa `26.99.24.153`. 🎯

