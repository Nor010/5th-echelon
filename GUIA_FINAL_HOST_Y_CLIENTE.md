# 🎮 Guía Final - Host y Cliente con Radmin VPN

## 📋 Información de Red

- **Red Radmin VPN**: `bl-aguipaiz`
- **IP del Host (Servidor)**: `26.99.24.153`
- **Puerto de Autenticación**: `21126`
- **Puerto Secure**: `21127`

---

# 🖥️ PARTE 1: HOST/SERVIDOR (Tu PC - NOR-SAVVLY-LAP)

## ✅ Requisitos Previos (Ya Completados)

- ✅ Rust, Cargo, Protoc instalados
- ✅ Proyecto compilado
- ✅ Base de datos creada con migraciones
- ✅ Radmin VPN instalado y conectado a `bl-aguipaiz`

---

## Paso 1: Conectarse a Radmin VPN

1. Abre **Radmin VPN**
2. Asegúrate de estar conectado a la red: **`bl-aguipaiz`**
3. Verifica tu IP en Radmin VPN (debería ser `26.99.24.153`)

**Para verificar tu IP en Radmin VPN:**
- Click derecho en el ícono de Radmin VPN → "Network Information"
- O desde PowerShell: `ipconfig` y busca la interfaz de Radmin VPN

---

## Paso 2: Iniciar el Servidor

Abre **PowerShell** y ejecuta:

```powershell
# Navegar al proyecto
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Iniciar el servidor
cargo run -p dedicated_server
```

### ✅ Verificación de que el Servidor Funciona

Deberías ver logs como:

```
service: sc_bl_secure
  Oct 31 XX:XX:XX.XXX INFO Listening on 0.0.0.0:21127
 service: sc_bl_auth
  Oct 31 XX:XX:XX.XXX INFO Listening on 0.0.0.0:21126
```

**IMPORTANTE**: 
- ✅ El servidor debe seguir **corriendo** mientras juegas
- ✅ No cierres esta ventana de PowerShell
- ✅ Si necesitas detener el servidor, presiona `Ctrl + C`

---

## Paso 3: Configurar Firewall (Si es Necesario)

Si tu amigo no puede conectarse, puede ser el firewall. Ejecuta esto como **Administrador**:

```powershell
# Permitir los puertos necesarios
netsh advfirewall firewall add rule name="5th-echelon-secure" dir=in action=allow protocol=TCP localport=21127
netsh advfirewall firewall add rule name="5th-echelon-auth" dir=in action=allow protocol=TCP localport=21126
netsh advfirewall firewall add rule name="5th-echelon-content" dir=in action=allow protocol=TCP localport=8000
netsh advfirewall firewall add rule name="5th-echelon-config" dir=in action=allow protocol=TCP localport=80
netsh advfirewall firewall add rule name="5th-echelon-api" dir=in action=allow protocol=TCP localport=50051
```

O desde la interfaz gráfica:
1. Windows Defender Firewall → Configuración avanzada
2. Reglas de entrada → Nueva regla
3. Puerto → TCP → Puertos: `21126, 21127, 8000, 80, 50051`
4. Permitir conexión → Aplicar a todos los perfiles

---

## Paso 4: Compartir Información con el Cliente

Comparte con tu amigo esta información:

```
IP del Servidor: 26.99.24.153
Puerto: 21126
Red Radmin VPN: bl-aguipaiz
```

---

## Paso 5: (Opcional) Probar Conexión Local

Antes de que tu amigo se conecte, puedes probar localmente:

```powershell
# En otra ventana de PowerShell
cargo run -p launcher
```

O si ya compilaste el launcher antes:
```powershell
.\target\debug\launcher.exe
```

**Configuración en el launcher:**
- IP: `127.0.0.1` (para prueba local) o `26.99.24.153` (para Radmin VPN)
- Puerto: `21126`

---

## Paso 6: Monitorear Estadísticas

Mientras juegas, en los logs del servidor verás mensajes como:

```
INFO: Player 1000 got a kill in session 1
INFO: Player 1000 died in session 1
INFO: Player 1000 detected in session 1
```

Esto confirma que las estadísticas se están guardando correctamente.

---

## ✅ Checklist del Host

Antes de que tu amigo se conecte, verifica:

- [ ] Radmin VPN está conectado a `bl-aguipaiz`
- [ ] Servidor está ejecutándose (ves "Listening on..." en los logs)
- [ ] Firewall permite los puertos (o está deshabilitado temporalmente)
- [ ] IP de Radmin VPN es `26.99.24.153` (verifica con `ipconfig`)
- [ ] Compartiste la IP y puerto con tu amigo

---

# 👤 PARTE 2: CLIENTE/INVITADO (Tu Amigo)

## ✅ Requisitos Previos

- ✅ Radmin VPN instalado
- ✅ Launcher del juego instalado (del mismo repositorio)
- ✅ Splinter Cell: Blacklist instalado

---

## Paso 1: Instalar Radmin VPN

1. Descarga desde: https://www.radmin-vpn.com/
2. Instala y crea una cuenta (o pide al host que te invite a la red)

---

## Paso 2: Conectarse a la Red Radmin VPN

1. Abre **Radmin VPN**
2. El host debe invitarte a la red `bl-aguipaiz` o darte el nombre de la red
3. Únete a la red `bl-aguipaiz`
4. Verifica que estás conectado

**Para verificar conexión:**
```powershell
# Hacer ping al host
ping 26.99.24.153
```

Deberías recibir respuestas. Si no funciona:
- Verifica que ambos están en la misma red Radmin VPN
- Verifica que Radmin VPN está ejecutándose en ambos PCs
- Verifica que el firewall no está bloqueando

---

## Paso 3: Instalar el Launcher

### Opción A: Si tienes el código fuente

1. Clona el repositorio:
   ```powershell
   git clone https://github.com/unixoide/5th-echelon.git
   cd 5th-echelon
   ```

2. Instala Rust (si no lo tienes):
   - Descarga desde: https://rustup.rs/
   - Instala siguiendo las instrucciones

3. Compila el launcher:
   ```powershell
   cargo build -p launcher
   ```

4. Ejecuta:
   ```powershell
   cargo run -p launcher
   # O:
   .\target\debug\launcher.exe
   ```

### Opción B: Si tienes el ejecutable precompilado

1. Descarga el launcher desde los releases: https://github.com/unixoide/5th-echelon/releases
2. Ejecuta `launcher.exe`

---

## Paso 4: Configurar el Launcher

1. Abre el launcher
2. Ve a la sección de configuración de servidor
3. **Crea un nuevo perfil de servidor**:
   - **Nombre**: `Servidor de [Nombre del Host]`
   - **IP**: `26.99.24.153`
   - **Puerto**: `21126`
   - Guarda el perfil

4. **Selecciona el perfil** y haz click en "Launch" o "Conectar"

---

## Paso 5: Conectarse al Servidor

1. En el launcher, selecciona el perfil del servidor que creaste
2. Haz click en **"Join Server"** o **"Launch"**
3. Si es tu primera vez, **crea un usuario**:
   - Ingresa un nombre de usuario
   - Ingresa una contraseña
   - Guarda las credenciales

4. **Espera a conectarse** - deberías ver el menú principal del juego

---

## Paso 6: Crear/Unirse a Sesión Coop

### Crear Sesión Coop:

1. En el menú principal, ve a **"Multiplayer"** → **"Coop"**
2. Click en **"Find Teammate"** o **"Quick Match"**
3. Espera a que tu amigo se una

### Unirse a Sesión Coop:

1. Si tu amigo ya creó la sesión, deberías verla en la lista
2. Haz click en **"Join"** o **"Unirse"**
3. Espera a que ambos estén listos

---

## Paso 7: Jugar y Ver Estadísticas

1. **Inicia una misión coop**
2. **Juega normalmente** - los eventos se guardan automáticamente
3. Para ver estadísticas en tiempo real (cuando implementemos el overlay):
   - Presiona `F5` durante el juego
   - Deberías ver una ventana con estadísticas

**Por ahora**, las estadísticas se guardan pero no se muestran en el overlay. Esto se implementará después.

---

## ✅ Checklist del Cliente

Antes de conectarte, verifica:

- [ ] Radmin VPN instalado y conectado a `bl-aguipaiz`
- [ ] Puedes hacer ping al host: `ping 26.99.24.153`
- [ ] Launcher instalado y funcionando
- [ ] Perfil de servidor configurado con IP `26.99.24.153` y puerto `21126`
- [ ] Usuario creado en el servidor (primera vez)

---

# 🔧 Troubleshooting

## Host no puede recibir conexiones

1. **Verifica que el servidor está corriendo**
   - Debe mostrar "Listening on 0.0.0.0:21126"

2. **Verifica Radmin VPN**
   ```powershell
   ipconfig
   # Busca la IP de Radmin VPN (debería ser 26.99.24.153)
   ```

3. **Verifica el firewall**
   - Permite los puertos o deshabilita temporalmente

4. **Prueba localmente primero**
   - Usa `127.0.0.1` en el launcher del host
   - Si funciona localmente pero no remotamente, es problema de red/firewall

## Cliente no puede conectarse

1. **Verifica ping al host**
   ```powershell
   ping 26.99.24.153
   ```
   Si no funciona, problema de Radmin VPN o firewall

2. **Verifica que ambos están en la misma red**
   - Ambos deben estar conectados a `bl-aguipaiz`

3. **Verifica la configuración del launcher**
   - IP: `26.99.24.153`
   - Puerto: `21126`

4. **Verifica que el host está ejecutando el servidor**
   - Pregúntale si ve "Listening on..." en los logs

## No se guardan estadísticas

1. **Verifica los logs del servidor** (en el host)
   - Deberías ver: "Player X got a kill in session Y"
   - Si no ves estos mensajes, el problema es de tracking

2. **Verifica que estás en sesión coop activa**
   - No solo en el lobby, sino en una misión jugándose

3. **Verifica la base de datos** (después de jugar):
   ```powershell
   # En el host
   sqlite3 5th-echelon.db "SELECT COUNT(*) FROM game_events;"
   sqlite3 5th-echelon.db "SELECT * FROM coop_statistics;"
   ```

---

# 📊 Ver Estadísticas Después de Jugar

## En el Host (Después de Detener el Servidor)

```powershell
# Ver eventos guardados
sqlite3 5th-echelon.db "SELECT event_type, COUNT(*) as count FROM game_events GROUP BY event_type;"

# Ver estadísticas por jugador
sqlite3 5th-echelon.db "SELECT u.username, cs.kills, cs.deaths, cs.detects, cs.revives FROM coop_statistics cs JOIN users u ON cs.user_id = u.id ORDER BY cs.kills DESC;"

# Ver eventos recientes
sqlite3 5th-echelon.db "SELECT * FROM game_events ORDER BY timestamp DESC LIMIT 10;"
```

---

# 🎯 Resumen Rápido

## Para el HOST:

1. ✅ Conectarse a Radmin VPN (`bl-aguipaiz`)
2. ✅ Ejecutar: `cargo run -p dedicated_server`
3. ✅ Dejar el servidor corriendo
4. ✅ Compartir IP: `26.99.24.153` y puerto: `21126`

## Para el CLIENTE:

1. ✅ Conectarse a Radmin VPN (`bl-aguipaiz`)
2. ✅ Instalar y ejecutar el launcher
3. ✅ Configurar servidor: IP `26.99.24.153`, puerto `21126`
4. ✅ Crear usuario y conectarse
5. ✅ Unirse a sesión coop y jugar

---

**¡Listo para jugar!** 🚀

Cuando juegues en coop, las estadísticas se guardarán automáticamente en la base de datos del servidor.

