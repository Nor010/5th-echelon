# 🌐 Configuración con Radmin VPN

## ✅ Estado Actual del Servidor

Tu servidor está funcionando correctamente y escuchando en:
- **Puerto 21127** (Secure Server)
- **Puerto 21126** (Authentication Server) 
- **Puerto 8000** (Content Server)
- **Puerto 80** (Online Config)
- **Puerto 50051** (API gRPC)

**IP Local**: `127.0.0.1` o `0.0.0.0` (escucha en todas las interfaces)
**IP Radmin VPN**: `26.99.24.153`

---

## 📋 Información de Tu Red Radmin VPN

- **Tu PC**: NOR-SAVVLY-LAP
- **IP Radmin VPN**: 26.99.24.153
- **Network Name**: bl-aguipaiz

---

## Paso 1: Verificar que el Servidor Sigue Corriendo

El servidor debe estar ejecutándose. Si lo detuviste, vuelve a ejecutar:

```powershell
cargo run -p dedicated_server
```

**Deja el servidor corriendo** mientras haces las pruebas.

---

## Paso 2: Verificar Base de Datos y Migraciones

En **otra ventana de PowerShell** (o mientras el servidor corre):

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Verificar que existe
Test-Path 5th-echelon.db

# Ver detalles del archivo
Get-Item 5th-echelon.db | Select-Object Name, Length, LastWriteTime
```

**Esperado**: 
- `Test-Path` retorna `True`
- El archivo tiene tamaño > 0 bytes
- `LastWriteTime` es reciente (cuando ejecutaste el servidor)

### Verificar Tablas (si tienes sqlite3)

```powershell
# Ver todas las tablas
sqlite3 5th-echelon.db ".tables"

# Deberías ver: game_events, coop_statistics, game_sessions, users, participants, etc.

# Ver estructura de game_events
sqlite3 5th-echelon.db ".schema game_events"

# Ver estructura de coop_statistics
sqlite3 5th-echelon.db ".schema coop_statistics"
```

---

## Paso 3: Configurar Firewall de Windows (Importante)

Para que otros PCs en Radmin VPN puedan conectarse:

### Opción A: Deshabilitar Firewall Temporalmente (Solo para pruebas)

```powershell
# Como administrador
netsh advfirewall set allprofiles state off
```

### Opción B: Permitir Puertos en Firewall (Recomendado)

```powershell
# Como administrador, permitir los puertos necesarios
netsh advfirewall firewall add rule name="5th-echelon-secure" dir=in action=allow protocol=TCP localport=21127
netsh advfirewall firewall add rule name="5th-echelon-auth" dir=in action=allow protocol=TCP localport=21126
netsh advfirewall firewall add rule name="5th-echelon-content" dir=in action=allow protocol=TCP localport=8000
netsh advfirewall firewall add rule name="5th-echelon-config" dir=in action=allow protocol=TCP localport=80
netsh advfirewall firewall add rule name="5th-echelon-api" dir=in action=allow protocol=TCP localport=50051
```

O desde la interfaz gráfica:
1. Windows Defender Firewall → Configuración avanzada
2. Reglas de entrada → Nueva regla
3. Puerto → TCP → Puertos específicos: `21127, 21126, 8000, 80, 50051`
4. Permitir conexión
5. Aplicar a todos los perfiles
6. Nombre: "5th-echelon Server"

---

## Paso 4: Probar Conexión desde Otro PC

### En el otro PC (tu amigo):

1. **Instalar Radmin VPN** y conectarse a la red `bl-aguipaiz`

2. **Verificar que pueden hacer ping**:
   ```powershell
   ping 26.99.24.153
   ```

3. **En el launcher del otro PC**, configurar:
   - **Server IP**: `26.99.24.153`
   - **Port**: `21126` (Authentication Server)

### O probar desde tu mismo PC primero:

```powershell
# Verificar que los puertos están abiertos
Test-NetConnection -ComputerName 127.0.0.1 -Port 21126
Test-NetConnection -ComputerName 127.0.0.1 -Port 21127
```

**Esperado**: `TcpTestSucceeded : True`

---

## Paso 5: Verificar que el Servidor Acepta Conexiones

Mientras el servidor corre, deberías ver en los logs cuando alguien se conecta:

```
INFO: Client connected from 26.XX.XX.XX
INFO: Client authenticated
```

---

## 📝 Resumen de Configuración

### En tu PC (Servidor):
- ✅ Servidor ejecutándose: `cargo run -p dedicated_server`
- ✅ IP Radmin VPN: `26.99.24.153`
- ✅ Puertos abiertos en firewall
- ✅ Base de datos creada: `5th-echelon.db`

### En el PC de tu amigo (Cliente):
- ✅ Radmin VPN instalado y conectado a `bl-aguipaiz`
- ✅ Launcher configurado con:
  - IP: `26.99.24.153`
  - Puerto: `21126`

---

## 🎯 Próximos Pasos

1. **Verifica la base de datos** (ejecuta los comandos del Paso 2)
2. **Abre los puertos en el firewall** (Paso 3)
3. **Deja el servidor corriendo**
4. **Conecta desde otro PC** usando la IP `26.99.24.153`

---

## 🐛 Troubleshooting

### No se puede conectar desde otro PC

1. **Verifica que el servidor está corriendo**
2. **Verifica que Radmin VPN está conectado** en ambos PCs
3. **Verifica el firewall** (permite los puertos)
4. **Verifica la IP** con `ipconfig` en Radmin VPN:
   ```powershell
   ipconfig
   # Busca la interfaz de Radmin VPN
   ```

### El servidor no acepta conexiones

- Verifica que escucha en `0.0.0.0` (no solo `127.0.0.1`)
- Verifica que los puertos no están bloqueados
- Revisa los logs del servidor para errores

---

**Siguiente acción**: Ejecuta los comandos del Paso 2 para verificar la base de datos. 🚀

