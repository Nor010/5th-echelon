# 🔧 Compilar Launcher con DLL Embebido

**Problema**: El launcher muestra "Installed DLL Version: 0.0.0", lo que significa que los hooks NO están instalados.

**Causa**: El launcher necesita compilarse con la feature `embed-dll` para incluir los hooks.

---

## ✅ Solución: Compilar Launcher con DLL

### Paso 1: Compilar el Launcher Correctamente

El launcher DEBE compilarse con la feature `embed-dll`:

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Compilar launcher con DLL embebido
cargo build -p launcher --release --features embed-dll
```

**Este comando**:
1. Compila los hooks como DLL (target i686-pc-windows-msvc)
2. Lo comprime y lo embebe en el launcher
3. Cuando ejecutas el launcher, descomprime el DLL y lo escribe como `uplay_r1_loader.dll`

---

### Paso 2: Copiar Launcher a la Carpeta del Juego

```powershell
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
$projectDir = "C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon"

Copy-Item "$projectDir\target\release\launcher.exe" -Destination "$gameDir\launcher.exe" -Force
```

---

### Paso 3: Ejecutar el Launcher (Primera Vez)

Cuando ejecutas el launcher por primera vez:

1. El launcher busca `uplay_r1_loader.dll` en la carpeta del juego
2. Hace backup: `uplay_r1_loader.orig.dll`
3. Descomprime el DLL embebido y lo escribe como `uplay_r1_loader.dll`

**Si el launcher da PANIC**, significa que:
- ❌ `uplay_r1_loader.dll` no existe en la carpeta del juego
- ❌ El launcher no está en la carpeta correcta

**Solución**: Verifica que `uplay_r1_loader.dll` existe (viene con el juego original).

---

### Paso 4: Verificar Versión del DLL en el Launcher

Después de ejecutar el launcher, verifica:

1. Abre el launcher
2. Debes ver: **"Installed DLL Version: [número]"** (NO `0.0.0`)

**Si aún dice `0.0.0`**, el launcher NO se compiló con `embed-dll` o el DLL no se desplegó correctamente.

---

## 🔍 Verificación Paso a Paso

### Test 1: Verificar que uplay_r1_loader.dll Existe

```powershell
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# Debe existir el DLL original
Test-Path "$gameDir\uplay_r1_loader.dll"
# Debe retornar: True

# O el backup si ya se ejecutó el launcher
Test-Path "$gameDir\uplay_r1_loader.orig.dll"
# Debe retornar: True (si ya se ejecutó el launcher antes)
```

---

### Test 2: Verificar Versión del DLL Instalado

El launcher lee la versión del DLL instalado. Si muestra `0.0.0`:

1. **El DLL no está instalado**
2. **O el DLL es incorrecto/incompatible**

---

## 🚨 Solución Manual (Si embed-dll No Funciona)

Si compilar con `embed-dll` no funciona, puedes copiar el DLL manualmente:

### Opción 1: Compilar Hooks y Copiar DLL

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Compilar hooks como DLL
cargo build -p hooks --target i686-pc-windows-msvc --release --target-dir target_i686

# Copiar DLL a la carpeta del juego
$dllPath = "target_i686\i686-pc-windows-msvc\release\uplay_r1_loader.dll"
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# Backup del original si no existe
if (-not (Test-Path "$gameDir\uplay_r1_loader.orig.dll")) {
    Copy-Item "$gameDir\uplay_r1_loader.dll" -Destination "$gameDir\uplay_r1_loader.orig.dll" -ErrorAction SilentlyContinue
}

# Copiar nuevo DLL
Copy-Item $dllPath -Destination "$gameDir\uplay_r1_loader.dll" -Force

Write-Host "✅ DLL instalado manualmente" -ForegroundColor Green
```

---

## ✅ Verificación Final

Después de instalar el DLL:

1. **Abre el launcher**
2. **Verifica que muestra**: "Installed DLL Version: [número]" (NO `0.0.0`)
3. **Inicia el juego desde el launcher**
4. **Observa los logs del servidor**: Debes ver actividad cuando el juego intenta conectarse

---

## 📝 Notas Importantes

- **El DLL debe ser de 32 bits** (i686-pc-windows-msvc) porque el juego es de 32 bits
- **El DLL se llama `uplay_r1_loader.dll`** porque el juego lo carga automáticamente
- **El launcher reemplaza el DLL original** (hace backup primero)
- **Si el DLL no está, el juego intentará conectarse a Uplay** (servidores oficiales)

---

## 🔧 Troubleshooting

### Error: "uplay_r1_loader.dll not found"

**Solución**: El DLL original no está en la carpeta del juego.
- Verifica que el juego está instalado correctamente
- El DLL viene con el juego original
- Si falta, reinstala el juego o cópialo de otra instalación

### Launcher muestra "Installed DLL Version: 0.0.0"

**Causa**: El launcher no se compiló con `embed-dll` o el DLL no se desplegó.

**Solución**:
1. Recompila: `cargo build -p launcher --release --features embed-dll`
2. O instala manualmente (ver arriba)

### El juego sigue intentando conectarse a Uplay

**Causa**: Los hooks NO están cargados (DLL no instalado o incorrecto).

**Verificación**:
1. Verifica que `uplay_r1_loader.dll` existe y es el correcto
2. Verifica que el launcher muestra versión del DLL (NO `0.0.0`)
3. Reinicia el juego desde el launcher (no directamente)

