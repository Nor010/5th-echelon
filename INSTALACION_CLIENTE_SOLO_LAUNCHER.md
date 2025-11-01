# 👤 Guía: Cliente - Solo con Launcher (Sin Repositorio)

## ✅ Lo que NECESITAS

- ✅ Splinter Cell: Blacklist instalado
- ✅ Radmin VPN instalado
- ✅ Solo `launcher.exe` (NO necesitas el repositorio completo)

---

## Paso 1: Descargar el Launcher

### Opción A: Descarga Precompilada (Recomendado)

1. **Ve a**: https://github.com/unixoide/5th-echelon/releases
2. **Descarga** el último release (busca `launcher.exe` en los archivos)
3. **Extrae** solo `launcher.exe`

### Opción B: Compilar Tú Mismo (Si prefieres)

Si tienes Rust instalado:

```powershell
# Clonar el repositorio
git clone https://github.com/unixoide/5th-echelon.git
cd 5th-echelon

# Compilar solo el launcher
cargo build -p launcher --release

# El ejecutable estará en:
# target\release\launcher.exe
```

---

## Paso 2: Encontrar la Carpeta del Juego

### Si tienes Steam:

1. Abre Steam
2. Click derecho en "Splinter Cell Blacklist"
3. Propiedades → Archivos Locales → Explorar
4. Navega a: `src\SYSTEM\`

**Ubicación típica:**
```
C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\
```

### Si tienes Uplay:

Busca una ubicación similar. El juego debe tener una carpeta `src\SYSTEM\` con `Blacklist_game.exe` dentro.

### Verificar:

En esa carpeta DEBES ver:
- ✅ `Blacklist_game.exe` O `Blacklist_DX11_game.exe`
- ✅ Otras DLLs y archivos del juego

---

## Paso 3: Copiar el Launcher a la Carpeta del Juego

```powershell
# Ejemplo para Steam (ajusta la ruta según tu instalación)
Copy-Item "launcher.exe" -Destination "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\launcher.exe"
```

**O manualmente:**
1. Abre la carpeta `src\SYSTEM\` del juego
2. Copia `launcher.exe` ahí
3. Deberías tener `Blacklist_game.exe` y `launcher.exe` en la misma carpeta

---

## Paso 4: Instalar Radmin VPN

1. **Descarga**: https://www.radmin-vpn.com/
2. **Instala** Radmin VPN
3. **Únete a la red** `bl-aguipaiz` (el host debe invitarte o darte el nombre)
4. **Verifica conexión**:
   ```powershell
   ping 26.99.24.153
   ```
   Deberías recibir respuestas.

---

## Paso 5: Ejecutar el Launcher

### Desde PowerShell:

```powershell
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
.\launcher.exe
```

### Desde Explorador:

1. Abre la carpeta `src\SYSTEM\` del juego
2. Doble click en `launcher.exe`

**✅ Si funciona correctamente:**
- Se abre la ventana del launcher
- NO aparece el error "Game not found"
- Puedes ver la interfaz

**❌ Si aparece "Game not found":**
- Verifica que `Blacklist_game.exe` está en la misma carpeta
- Verifica que el juego está instalado correctamente (no solo copiado)

---

## Paso 6: Configurar el Servidor

1. **En el launcher**, busca la opción de configuración de servidor
2. **Crea un nuevo perfil de servidor**:
   - **Nombre**: `Servidor de [Nombre del Host]`
   - **IP**: `26.99.24.153`
   - **Puerto**: `21126`
   - Guarda el perfil

3. **Selecciona el perfil** y haz click en "Join Server" o "Launch"

---

## Paso 7: Crear Usuario (Primera Vez)

Si es tu primera vez conectándote:

1. El launcher te pedirá **crear un usuario**
2. Ingresa:
   - Nombre de usuario (el que quieras)
   - Contraseña
3. Guarda las credenciales

---

## Paso 8: Jugar Coop

1. **Conéctate al servidor** usando el perfil que creaste
2. **Ve a Multiplayer → Coop**
3. **Crea o únete a una sesión coop** con tu amigo
4. **¡Juega!**

---

## ✅ Checklist del Cliente

Antes de conectarte, verifica:

- [ ] Launcher descargado (`launcher.exe`)
- [ ] Launcher copiado a `src\SYSTEM\` del juego
- [ ] Ejecutado desde esa carpeta
- [ ] No aparece error "Game not found"
- [ ] Radmin VPN instalado y conectado a `bl-aguipaiz`
- [ ] Puedes hacer ping al host: `ping 26.99.24.153`
- [ ] Perfil de servidor configurado: IP `26.99.24.153`, puerto `21126`
- [ ] Usuario creado en el servidor

---

## 🐛 Troubleshooting

### Error: "Game not found"

**Solución:**
- Verifica que `launcher.exe` está en la misma carpeta que `Blacklist_game.exe`
- Verifica que el juego está instalado correctamente (no solo copiado manualmente)
- Intenta ejecutar el launcher desde la carpeta `src\SYSTEM\` directamente

### No puedo conectarme al servidor

**Solución:**
1. Verifica que Radmin VPN está conectado en ambos PCs
2. Verifica ping: `ping 26.99.24.153`
3. Verifica que el host tiene el servidor corriendo
4. Verifica la IP y puerto en la configuración del launcher

### El launcher no abre

**Solución:**
- Verifica que estás ejecutando desde la carpeta correcta
- Verifica que el juego está instalado
- Reinstala el juego si es necesario

---

**¡Listo! Solo necesitas el `launcher.exe` y colocarlo en la carpeta del juego.** 🚀

