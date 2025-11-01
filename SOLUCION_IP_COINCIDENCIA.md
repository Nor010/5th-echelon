# ✅ Solución: Coincidencia de IP entre Servidor y Perfil

**Problema**: El juego dice "intentando conectar con uplay" aunque el servidor está corriendo.

**Causa**: La IP en tu perfil NO coincide con la IP que está escuchando el servidor.

---

## 🎯 Regla Fundamental

**La IP en el perfil DEBE ser la misma que la IP que está escuchando el servidor.**

---

## 📋 Tabla de Configuración

| Servidor escucha en | Perfil del HOST debe usar | Perfil del CLIENTE debe usar |
|---------------------|---------------------------|----------------------------|
| `0.0.0.0` (All IPs) | `127.0.0.1` o `26.99.24.153` | `26.99.24.153` |
| `26.99.24.153` (Radmin VPN) | `26.99.24.153` | `26.99.24.153` |
| `127.0.0.1` (Localhost) | `127.0.0.1` | ❌ No funciona (solo local) |

---

## 🔧 Configuración Paso a Paso

### Para el HOST:

#### Paso 1: Configurar Servidor

**Opción A: Si "All IPs" falla con "Address in Use"**

1. En **"Server Management"**:
   - Selecciona: `26.99.24.153 (Radmin VPN)` ← **NO "All IPs"**
   - Marca: ✅ "Use different public IP"
   - Public IP: `26.99.24.153`
   - Click: **"Start"**

**Opción B: Si "All IPs" funciona sin errores**

1. En **"Server Management"**:
   - Selecciona: `All IPs`
   - Click: **"Start"**

#### Paso 2: Configurar Perfil

**Si usaste Radmin VPN IP (`26.99.24.153`) en el servidor:**

```
Profile Name: [Tu nombre]
Server: 26.99.24.153  ← MISMA IP que el servidor
Username: [Tu nombre]
Password: [Tu contraseña]
Adapter: Any adapter
```

**Si usaste "All IPs" (`0.0.0.0`) en el servidor:**

```
Profile Name: [Tu nombre]
Server: 127.0.0.1  ← Puedes usar localhost
Username: [Tu nombre]
Password: [Tu contraseña]
Adapter: Any adapter
```

---

### Para el CLIENTE:

**Siempre usa la IP Radmin VPN del host:**

```
Profile Name: [Tu nombre]
Server: 26.99.24.153  ← IP Radmin VPN del host
Username: [Tu nombre - diferente al host]
Password: [Tu contraseña]
Adapter: Any adapter
```

---

## ✅ Verificación

### Verificar qué IP está escuchando el servidor:

**En los logs del launcher (pestaña "Logs"):**

Busca líneas como:
```
Listening on 26.99.24.153:21126  ← Esta es la IP que usa el servidor
```

O:
```
Listening on 0.0.0.0:21126  ← All IPs (puedes usar 127.0.0.1 o 26.99.24.153)
```

### Verificar tu perfil:

1. Abre el perfil en "Join Server"
2. Verifica que **Server** coincida con la IP de los logs
3. Si no coincide, **edita el perfil** y cambia la IP

---

## 🚨 Errores Comunes

### ❌ Error 1: Perfil usa `127.0.0.1` pero servidor escucha en `26.99.24.153`

**Síntoma**: "Splinter Cell Online no está disponible"

**Solución**: Cambia el perfil a `26.99.24.153`

---

### ❌ Error 2: Perfil usa `26.99.24.153` pero servidor escucha en `127.0.0.1`

**Síntoma**: "Splinter Cell Online no está disponible"

**Solución**: Cambia el servidor a `26.99.24.153` o el perfil a `127.0.0.1`

---

### ❌ Error 3: "All IPs" da "Address in Use"

**Síntoma**: Error al hacer "Start" en Server Management

**Solución**: 
1. Usa IP específica (`26.99.24.153`) en lugar de "All IPs"
2. Ajusta el perfil para usar la misma IP

---

## 🎮 Ejemplo Completo

### HOST Configuración:

**Server Management:**
- IP to listen on: `26.99.24.153 (Radmin VPN)`
- Use different public IP: ✅ Marcado
- Public IP: `26.99.24.153`
- Status: **Started** (botón dice "Stop")

**Perfil:**
- Server: `26.99.24.153` ← Coincide con servidor
- Username: `hostplayer`
- Adapter: `Any adapter`

### CLIENTE Configuración:

**Perfil:**
- Server: `26.99.24.153` ← IP del host
- Username: `clientplayer` ← Diferente al host
- Adapter: `Any adapter`

---

**✅ Si ambas IPs coinciden, el juego se conectará correctamente.**

