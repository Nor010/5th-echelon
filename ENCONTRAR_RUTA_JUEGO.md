# 🔍 Cómo Encontrar la Ruta Correcta del Juego

## El Problema

El error indica que la ruta del juego no existe o está mal configurada.

---

## 🔍 Método 1: Buscar el Ejecutable del Juego

Ejecuta esto en PowerShell para encontrar dónde está instalado el juego:

```powershell
# Buscar Blacklist_game.exe en tu disco
Get-ChildItem -Path "C:\" -Filter "Blacklist_game.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
```

O busca en las ubicaciones más comunes:

```powershell
# Steam
$steamPath = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Test-Path "$steamPath\Blacklist_game.exe"

# Si existe, muestra:
$steamPath
```

---

## 🔍 Método 2: Desde Steam (Más Fácil)

1. Abre Steam
2. Click derecho en "Splinter Cell Blacklist"
3. Propiedades → Archivos Locales → **Explorar**
4. Navega a: `src\SYSTEM\`
5. Copia la ruta completa desde la barra de direcciones del Explorador

**Ejemplo de ruta completa:**
```
C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM
```

---

## 🔍 Método 3: Desde el Registro de Windows

El launcher también busca en el registro. Ejecuta esto:

```powershell
# Buscar en el registro
$regPath = Get-ItemProperty -Path "HKLM:\SOFTWARE\Ubisoft\Splinter Cell Blacklist" -Name "installdir" -ErrorAction SilentlyContinue
if ($regPath) {
    $gameDir = $regPath.installdir
    Write-Host "Encontrado en registro: $gameDir"
    
    # Buscar SYSTEM
    $systemDir = Join-Path $gameDir "src\SYSTEM"
    if (Test-Path "$systemDir\Blacklist_game.exe") {
        Write-Host "Ruta correcta: $systemDir"
        $systemDir
    }
}
```

---

## ✅ Una Vez que Encuentres la Ruta

Cuando tengas la ruta completa (ejemplo: `C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM`):

```powershell
# 1. Guardar en variable
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# 2. Verificar que existe Blacklist_game.exe
Test-Path "$gameDir\Blacklist_game.exe"
# Debe retornar: True

# 3. Copiar el launcher
Copy-Item "target\debug\launcher.exe" -Destination "$gameDir\launcher.exe"

# 4. Verificar que se copió
Test-Path "$gameDir\launcher.exe"
# Debe retornar: True
```

---

## 🎯 Comando Completo (Ajusta la Ruta)

```powershell
# REEMPLAZA esta ruta con la que encontraste:
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# Verificar
if (Test-Path "$gameDir\Blacklist_game.exe") {
    Write-Host "✅ Ruta correcta: $gameDir" -ForegroundColor Green
    Copy-Item "target\debug\launcher.exe" -Destination "$gameDir\launcher.exe"
    Write-Host "✅ Launcher copiado exitosamente" -ForegroundColor Green
} else {
    Write-Host "❌ La ruta no es correcta o el juego no está ahí" -ForegroundColor Red
    Write-Host "Busca la ruta con uno de los métodos arriba" -ForegroundColor Yellow
}
```

---

## 📝 Script Automático para Buscar

Ejecuta esto para buscar automáticamente:

```powershell
# Buscar en ubicaciones comunes
$locations = @(
    "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM",
    "C:\Program Files\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM",
    "D:\SteamLibrary\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM",
    "E:\SteamLibrary\steamapps\common\Tom Clantic's Splinter Cell Blacklist\src\SYSTEM"
)

foreach ($loc in $locations) {
    if (Test-Path "$loc\Blacklist_game.exe") {
        Write-Host "✅ Encontrado en: $loc" -ForegroundColor Green
        $gameDir = $loc
        break
    }
}

if ($gameDir) {
    Write-Host ""
    Write-Host "Usa esta ruta:" -ForegroundColor Cyan
    Write-Host "`$gameDir = '$gameDir'" -ForegroundColor White
} else {
    Write-Host "❌ No encontrado en ubicaciones comunes" -ForegroundColor Red
    Write-Host "Busca manualmente desde Steam" -ForegroundColor Yellow
}
```

---

**Ejecuta el script de búsqueda y usa la ruta que encuentre para copiar el launcher.** 🔍

