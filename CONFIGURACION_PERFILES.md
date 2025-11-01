# 📋 Guía Rápida: Configuración de Perfiles

## 🎯 Regla de Oro

- **HOST** = `127.0.0.1` (localhost)
- **CLIENTE** = `26.99.24.153` (IP Radmin VPN del host)

---

## 🖥️ Configuración del HOST

### En el Launcher del Host:

1. **Crea un perfil nuevo** o edita el existente
2. **Configura así:**
   ```
   Nombre: Servidor Local
   Server: 127.0.0.1
   Puerto: 21126
   Username: [Tu nombre de usuario]
   Password: [Tu contraseña]
   Adapter: Any adapter
   ```
3. **Guarda** y **selecciona este perfil**
4. **Conecta**

---

## 👤 Configuración del CLIENTE

### En el Launcher del Cliente:

1. **Crea un perfil nuevo**
2. **Configura así:**
   ```
   Nombre: Servidor del Host
   Server: 26.99.24.153
   Puerto: 21126
   Username: [Nombre diferente al del host]
   Password: [Su contraseña]
   Adapter: Any adapter
   ```
3. **Guarda** y **selecciona este perfil**
4. **Conecta**

---

## ✅ Verificación Rápida

### Host:
```powershell
# Verificar que el servidor está corriendo
# Deberías ver en los logs: "Listening on 0.0.0.0:21126"

# Verificar conexión local
Test-NetConnection -ComputerName 127.0.0.1 -Port 21126
# Debería mostrar: TcpTestSucceeded : True
```

### Cliente:
```powershell
# Verificar ping al host
ping 26.99.24.153
# Debería responder

# Verificar Radmin VPN
# Asegúrate de estar conectado a bl-aguipaiz
```

---

## 🔧 Si el Host Aún No Conecta

1. **Verifica el perfil**: ¿Usa `127.0.0.1`? (NO `26.99.24.153`)
2. **Verifica el adapter**: ¿No está en "Radmin VPN"? (Usa "Any adapter" o tu adaptador principal)
3. **Verifica el servidor**: ¿Está corriendo? (`cargo run -p dedicated_server`)
4. **Reinicia el launcher**: A veces ayuda

---

**Recuerda: HOST = localhost, CLIENTE = IP Radmin VPN** 🎯

