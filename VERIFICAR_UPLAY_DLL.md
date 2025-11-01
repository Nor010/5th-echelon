# 🔍 Verificar uplay_r1_loader.dll

**El juego carga automáticamente `uplay_r1_loader.dll`**, que contiene los hooks. Si este archivo no está o es incorrecto, los hooks NO se inyectarán.

---

## ✅ Verificación Rápida

### Paso 1: Verificar que `uplay_r1_loader.dll` Existe

Ejecuta en PowerShell:

```powershell
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# Verificar que existe
Test-Path "$gameDir\uplay_r1_loader.dll"
```

**Debe retornar**: `True`

**Si retorna `False`**, el launcher no puede inyectar los hooks.

---

### Paso 2: Verificar Versión del DLL

El launcher muestra la versión del DLL. En el launcher, deberías ver:

```
Installed DLL Version: [número de versión]
```

**Si dice `0.0.0`**, el DLL NO está instalado o es incorrecto.

---

### Paso 3: Verificar que el Launcher Está en la Carpeta Correcta

El launcher DEBE estar en la misma carpeta que `Blacklist_game.exe` y `uplay_r1_loader.dll`:

```powershell
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# Deben existir todos estos archivos:
Test-Path "$gameDir\launcher.exe"
Test-Path "$gameDir\Blacklist_game.exe"
Test-Path "$gameDir\uplay_r1_loader.dll"
```

**Todos deben retornar**: `True`

---

## 🔧 Solución si Falta uplay_r1_loader.dll

Si `uplay_r1_loader.dll` no existe o está en `0.0.0`:

### Opción 1: Recompilar el Launcher con DLL Embebido

El launcher necesita compilarse con la feature `embed-dll`:

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Compilar launcher con DLL embebido
cargo build -p launcher --release --features embed-dll
```

Esto:
1. Compila los hooks como DLL
2. Lo embebe en el launcher
3. Lo descomprime y escribe como `uplay_r1_loader.dll` cuando ejecutas el launcher

### Opción 2: Copiar uplay_r1_loader.dll Manualmente

Si el DLL ya está compilado:

```powershell
# Buscar el DLL compilado
$dllPath = Get-ChildItem -Path "C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon\target_i686\i686-pc-windows-msvc\release" -Filter "uplay_r1_loader.dll" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1

# Si no existe, compilar hooks:
# cargo build -p hooks --target i686-pc-windows-msvc --release --target-dir target_i686

# Copiar a la carpeta del juego
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
if ($dllPath) {
    Copy-Item $dllPath.FullName -Destination "$gameDir\uplay_r1_loader.dll" -Force
    Write-Host "✅ DLL copiado" -ForegroundColor Green
} else {
    Write-Host "❌ DLL no encontrado. Necesitas compilar hooks primero." -ForegroundColor Red
}
```

---

## 🎯 Verificación Completa

### Checklist:

- [ ] `launcher.exe` está en `src\SYSTEM\`
- [ ] `Blacklist_game.exe` está en `src\SYSTEM\`
- [ ] `uplay_r1_loader.dll` está en `src\SYSTEM\`
- [ ] Launcher muestra "Installed DLL Version" con un número (NO `0.0.0`)
- [ ] El juego se inicia desde el launcher (no directamente)

---

## 🚨 Problema: Launcher Muestra "Installed DLL Version: 0.0.0"

Esto significa que el DLL NO está instalado o es incorrecto.

**Solución**:

1. **Compilar hooks**:
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   cargo build -p hooks --target i686-pc-windows-msvc --release --target-dir target_i686
   ```

2. **Copiar DLL**:
   ```powershell
   $dllPath = "C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon\target_i686\i686-pc-windows-msvc\release\uplay_r1_loader.dll"
   $gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
   
   if (Test-Path $dllPath) {
       Copy-Item $dllPath -Destination "$gameDir\uplay_r1_loader.dll" -Force
       Write-Host "✅ DLL copiado" -ForegroundColor Green
   } else {
       Write-Host "❌ Error: DLL no encontrado en $dllPath" -ForegroundColor Red
   }
   ```

3. **Reiniciar el launcher** y verificar que ahora muestra la versión correcta.

---

## 📝 Cómo Funciona

1. El juego carga automáticamente `uplay_r1_loader.dll` al iniciar
2. El launcher reemplaza este DLL con su propia versión que contiene los hooks
3. Los hooks modifican el comportamiento del juego para conectarse al servidor local
4. Los hooks crean `config.toml` con la configuración del servidor

**Si `uplay_r1_loader.dll` no existe o es incorrecto**, los hooks NO se cargan y el juego intentará conectarse a Uplay (los servidores oficiales).

