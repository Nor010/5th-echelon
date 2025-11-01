# 🔧 Solución: "Game not found" - Ubicación del Launcher

## 📋 El Problema

El launcher necesita encontrar el juego en una de estas ubicaciones:
1. En la misma carpeta donde está `launcher.exe`
2. En el registro de Windows (donde está instalado el juego)
3. En rutas relativas desde donde está el launcher

---

# 🖥️ SOLUCIÓN PARA EL HOST

## Opción 1: Colocar el Launcher en la Carpeta del Juego (Recomendado)

### Ubicación del Juego (Steam):

Normalmente el juego está en:
```
C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\
```

O si está instalado en otra ubicación de Steam:
```
[Tu Unidad]\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\
```

### Pasos:

1. **Encuentra la carpeta del juego**:
   - Abre Steam
   - Click derecho en "Splinter Cell Blacklist" → Propiedades → Archivos Locales → Explorar
   - Navega a `src\SYSTEM\`

2. **Copia el launcher ahí**:
   ```powershell
   # Si compilaste el launcher, copia el ejecutable:
   Copy-Item "target\debug\launcher.exe" -Destination "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\launcher.exe"
   
   # O si tienes el release:
   Copy-Item "target\release\launcher.exe" -Destination "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\launcher.exe"
   ```

3. **Ejecuta el launcher desde esa ubicación**:
   ```powershell
   cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   .\launcher.exe
   ```

---

## Opción 2: Verificar el Registro de Windows

El launcher también busca el juego en el registro. Si el juego está instalado correctamente, debería encontrarlo automáticamente.

**Verifica la instalación del juego:**
- El juego debe estar instalado normalmente (Steam, Uplay, etc.)
- No debe estar solo copiado manualmente

---

## Opción 3: Crear Script de Ejecución

Crea un script que cambie al directorio del juego antes de ejecutar:

```powershell
# Crear archivo: launch.ps1
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
cd $gameDir
& "C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon\target\debug\launcher.exe"
```

---

# 👤 SOLUCIÓN PARA EL CLIENTE (Solo Launcher)

## Paso 1: Descargar el Launcher Precompilado

El cliente **NO necesita** el repositorio completo, solo el launcher.

1. **Opción A - Desde Releases**:
   - Ve a: https://github.com/unixoide/5th-echelon/releases
   - Descarga el último release
   - Extrae solo `launcher.exe`

2. **Opción B - Compilar Solo el Launcher** (si prefiere):
   ```powershell
   # Clonar solo para compilar el launcher
   git clone https://github.com/unixoide/5th-echelon.git
   cd 5th-echelon
   cargo build -p launcher --release
   # El ejecutable estará en: target\release\launcher.exe
   ```

---

## Paso 2: Colocar el Launcher en la Carpeta del Juego

1. **Encuentra tu instalación del juego**:
   - Steam: `Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\`
   - Uplay: Similar estructura

2. **Copia `launcher.exe`** a esa carpeta (`src\SYSTEM\`)

3. **Ejecuta desde ahí**:
   ```powershell
   cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   .\launcher.exe
   ```

---

## Paso 3: Verificar que Funciona

Al ejecutar el launcher, deberías ver:
- ✅ La ventana del launcher se abre
- ✅ **NO** aparece el error "Game not found"
- ✅ Puedes ver la interfaz del launcher

Si aún aparece el error:
- Verifica que `Blacklist_game.exe` o `Blacklist_DX11_game.exe` está en la misma carpeta
- Verifica que el juego está instalado correctamente (no solo copiado)

---

## Paso 4: Configurar el Servidor en el Launcher

1. **Abre el launcher** (desde la carpeta del juego)
2. **Ve a "Join Server"** o configuración de servidor
3. **Crea un nuevo perfil**:
   - Nombre: `Servidor de [Nombre del Host]`
   - IP: `26.99.24.153` (IP del host en Radmin VPN)
   - Puerto: `21126`
   - Guarda

4. **Conéctate al servidor**

---

# 📝 Resumen Rápido

## Para el HOST:

```powershell
# 1. Copiar launcher a la carpeta del juego
Copy-Item "target\debug\launcher.exe" -Destination "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\launcher.exe"

# 2. Ejecutar desde ahí
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
.\launcher.exe
```

## Para el CLIENTE:

1. **Descargar `launcher.exe`** desde releases de GitHub
2. **Copiarlo a** la carpeta `src\SYSTEM\` del juego
3. **Ejecutar** desde esa carpeta
4. **Configurar** servidor con IP `26.99.24.153`, puerto `21126`

---

# 🎯 Ubicaciones Comunes del Juego

## Steam:

```
C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\
```

## Uplay:

```
C:\Program Files (x86)\Ubisoft\Ubisoft Game Launcher\games\Splinter Cell Blacklist\src\SYSTEM\
```

O similar, depende de dónde instalaste Uplay.

## Verificar tu Ubicación:

**Desde Steam:**
1. Click derecho en el juego → Propiedades
2. Archivos Locales → Explorar
3. Navega a `src\SYSTEM\`

**Desde Explorador de Archivos:**
Busca `Blacklist_game.exe` o `Blacklist_DX11_game.exe` en tu disco.

---

# ✅ Checklist Final

## Host:
- [ ] Launcher copiado a `src\SYSTEM\` del juego
- [ ] Ejecutado desde esa carpeta
- [ ] No aparece error "Game not found"
- [ ] Launcher funciona correctamente

## Cliente:
- [ ] Launcher descargado (de releases o compilado)
- [ ] Launcher copiado a `src\SYSTEM\` del juego
- [ ] Ejecutado desde esa carpeta
- [ ] Configurado servidor con IP `26.99.24.153`, puerto `21126`
- [ ] Puede conectarse al servidor

---

**¡El launcher debe estar en la misma carpeta que `Blacklist_game.exe`!** 🎮

