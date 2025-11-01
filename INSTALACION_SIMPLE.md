# 🚀 Instalación Simple - Todo desde Terminal

Guía simplificada para instalar todo lo necesario desde PowerShell.

---

## 📋 Requisitos Previos

- Windows 10/11
- PowerShell (viene con Windows)
- Acceso a Internet
- Permisos de administrador (para algunas instalaciones)

---

## ✅ Paso 1: Instalar Rust

Abre **PowerShell como Administrador** y ejecuta:

```powershell
# Descargar e instalar Rust
Invoke-WebRequest -Uri "https://win.rustup.rs/x86_64" -OutFile "$env:TEMP\rustup-init.exe"
& "$env:TEMP\rustup-init.exe"

# Durante la instalación, presiona: 1 (para instalar por defecto)
```

**Después de instalar:**
1. **Cierra PowerShell completamente**
2. **Abre PowerShell de nuevo** (esto actualiza el PATH)

**Verificar:**
```powershell
rustc --version
cargo --version
```

**Esperado**: Deberías ver las versiones de Rust y Cargo.

---

## ✅ Paso 2: Instalar Protoc (Protocol Buffers)

### Opción A: Con Chocolatey (Recomendado - Más Fácil)

Si tienes Chocolatey instalado:

```powershell
choco install protoc -y
```

Si NO tienes Chocolatey, instálalo primero:

```powershell
# Instalar Chocolatey (como administrador)
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Luego instalar protoc
choco install protoc -y
```

### Opción B: Manual (Si no quieres Chocolatey)

```powershell
# Crear directorio
New-Item -ItemType Directory -Force -Path "C:\tools\protoc"

# Descargar protoc (ejemplo con última versión - ajusta la URL si es necesario)
Invoke-WebRequest -Uri "https://github.com/protocolbuffers/protobuf/releases/download/v27.0/protoc-27.0-win64.zip" -OutFile "$env:TEMP\protoc.zip"

# Extraer
Expand-Archive -Path "$env:TEMP\protoc.zip" -DestinationPath "C:\tools\protoc" -Force

# Agregar al PATH permanentemente
[System.Environment]::SetEnvironmentVariable("PROTOC", "C:\tools\protoc\bin\protoc.exe", "User")
[System.Environment]::SetEnvironmentVariable("Path", [System.Environment]::GetEnvironmentVariable("Path", "User") + ";C:\tools\protoc\bin", "User")
```

**Cierra y vuelve a abrir PowerShell**, luego verifica:

```powershell
protoc --version
```

**Esperado**: `libprotoc 27.0` o similar

---

## ✅ Paso 3: Instalar SQLite3

### Con Chocolatey (Más Fácil):

```powershell
choco install sqlite -y
```

### Manual (Si prefieres):

```powershell
# Descargar SQLite
Invoke-WebRequest -Uri "https://www.sqlite.org/2024/sqlite-tools-win-x64-3490100.zip" -OutFile "$env:TEMP\sqlite.zip"

# Extraer
New-Item -ItemType Directory -Force -Path "C:\tools\sqlite"
Expand-Archive -Path "$env:TEMP\sqlite.zip" -DestinationPath "C:\tools\sqlite" -Force

# Agregar al PATH
[System.Environment]::SetEnvironmentVariable("Path", [System.Environment]::GetEnvironmentVariable("Path", "User") + ";C:\tools\sqlite", "User")
```

**Cierra y vuelve a abrir PowerShell**, luego verifica:

```powershell
sqlite3 --version
```

**Esperado**: `3.49.1` o similar

---

## ✅ Paso 4: Instalar Just (Opcional pero Útil)

```powershell
cargo install just
```

**Nota**: Puede tardar varios minutos.

**Verificar:**
```powershell
just --version
```

---

## ✅ Paso 5: Verificar Todo Está Instalado

Ejecuta este comando para verificar:

```powershell
Write-Host "=== Verificación ===" -ForegroundColor Cyan; Write-Host ""; Write-Host "Rust:" -ForegroundColor Yellow; rustc --version; Write-Host "Cargo:" -ForegroundColor Yellow; cargo --version; Write-Host "Protoc:" -ForegroundColor Yellow; protoc --version; Write-Host "SQLite3:" -ForegroundColor Yellow; sqlite3 --version; Write-Host "Just:" -ForegroundColor Yellow; just --version; Write-Host ""; Write-Host "=== Todo Listo ===" -ForegroundColor Green
```

**Deberías ver todas las versiones** sin errores.

---

## ✅ Paso 6: Compilar el Proyecto

```powershell
# Navegar al proyecto
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Compilar servidor (primera vez: 10-20 minutos)
cargo build -p dedicated_server

# Compilar launcher (opcional, si quieres probarlo)
cargo build -p launcher
```

---

## ✅ Paso 7: Ejecutar el Servidor

```powershell
# Opción 1: Con cargo
cargo run -p dedicated_server

# Opción 2: Con just
just serve

# Opción 3: Ejecutable directo
.\target\debug\dedicated_server.exe
```

**Deja el servidor corriendo** para que las migraciones se ejecuten.

---

## ✅ Paso 8: Verificar Base de Datos

En **otra ventana de PowerShell**:

```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Verificar que existe
Test-Path 5th-echelon.db

# Ver tablas
sqlite3 5th-echelon.db ".tables"

# Ver estructura de nuestras tablas nuevas
sqlite3 5th-echelon.db ".schema game_events"
sqlite3 5th-echelon.db ".schema coop_statistics"
```

**Deberías ver** `game_events` y `coop_statistics` en la lista de tablas.

---

## 📋 Comandos Completos (Copy-Paste)

Ejecuta estos comandos **uno por uno** en PowerShell como Administrador:

```powershell
# 1. Instalar Rust
Invoke-WebRequest -Uri "https://win.rustup.rs/x86_64" -OutFile "$env:TEMP\rustup-init.exe"; & "$env:TEMP\rustup-init.exe"
# Presiona 1 cuando pregunte

# 2. Cerrar y reabrir PowerShell, luego:
# Instalar Chocolatey (si no lo tienes)
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# 3. Instalar Protoc
choco install protoc -y

# 4. Instalar SQLite3
choco install sqlite -y

# 5. Instalar Just
cargo install just

# 6. Verificar
rustc --version; cargo --version; protoc --version; sqlite3 --version; just --version

# 7. Compilar
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
cargo build -p dedicated_server

# 8. Ejecutar
cargo run -p dedicated_server
```

---

## ⚠️ Solución de Problemas

### Si algún comando falla:

1. **Ejecuta PowerShell como Administrador** (Click derecho → Ejecutar como administrador)
2. **Verifica tu conexión a Internet**
3. **Si protoc no funciona después de instalar**:
   ```powershell
   # Cerrar y reabrir PowerShell
   # O configurar manualmente:
   $env:PATH += ";C:\tools\protoc\bin"
   ```

### Si no tienes Chocolatey y no quieres instalarlo:

Usa la opción manual de cada herramienta (más arriba en este documento).

---

## ✅ Checklist

- [ ] Rust instalado (`rustc --version` funciona)
- [ ] Cargo instalado (`cargo --version` funciona)
- [ ] Protoc instalado (`protoc --version` funciona)
- [ ] SQLite3 instalado (`sqlite3 --version` funciona)
- [ ] Just instalado (`just --version` funciona) - Opcional
- [ ] Proyecto compila (`cargo build -p dedicated_server`)
- [ ] Servidor ejecuta (`cargo run -p dedicated_server`)
- [ ] Base de datos creada (`5th-echelon.db` existe)
- [ ] Tablas verificadas (`sqlite3 .tables` muestra `game_events` y `coop_statistics`)

---

**¡Listo! Todo desde terminal, sin complicaciones.** 🚀

