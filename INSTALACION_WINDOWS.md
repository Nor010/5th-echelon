# 📦 Instalación Paso a Paso - Windows

## ✅ Estado Actual

He verificado tu sistema:
- ✅ Git: Instalado (versión 2.49.0)
- ❌ Rust: NO instalado
- ❌ Cargo: NO instalado  
- ❌ Protoc: NO instalado
- ❌ Just: NO instalado

Vamos a instalar todo desde cero.

---

## Paso 1: Instalar Rust (Obligatorio)

### Método Recomendado: rustup

1. **Abre PowerShell como Administrador** (Click derecho → Ejecutar como administrador)

2. **Descarga e instala rustup**:
   ```powershell
   # Opción A: Descargar desde el navegador
   # Ve a: https://rustup.rs/
   # Descarga rustup-init.exe y ejecútalo
   
   # Opción B: Usar PowerShell (directo)
   Invoke-WebRequest -Uri "https://win.rustup.rs/x86_64" -OutFile "$env:TEMP\rustup-init.exe"
   & "$env:TEMP\rustup-init.exe"
   ```

3. **Durante la instalación**:
   - Presiona `1` para "Proceed with installation (default)"
   - Espera a que termine

4. **Cierra y vuelve a abrir PowerShell** (importante para que se actualice el PATH)

5. **Verifica la instalación**:
   ```powershell
   rustc --version
   cargo --version
   ```

   **Esperado**: Deberías ver versiones como:
   ```
   rustc 1.85.0-nightly (d117b7f21 2024-12-31)
   cargo 1.85.0-nightly (d117b7f21 2024-12-31)
   ```

### Si hay problemas:

- **Error "rustc no se reconoce"**: Cierra y vuelve a abrir PowerShell
- **Necesitas Visual Studio Build Tools**: El instalador te dirá cómo obtenerlos

---

## Paso 2: Instalar Protobuf Compiler (Obligatorio)

### Opción A: Usando Chocolatey (Recomendado si lo tienes)

```powershell
choco install protoc
```

### Opción B: Descarga Manual

1. **Ve a**: https://github.com/protocolbuffers/protobuf/releases/latest

2. **Descarga**: `protoc-X.X.X-win64.zip` (la versión más reciente)

3. **Extrae el ZIP** a una carpeta, ejemplo: `C:\tools\protoc`

4. **Agrega al PATH**:
   - Copia `protoc.exe` a `C:\Windows\System32`
   - O agrega la carpeta `bin` al PATH de Windows

5. **O configura variable de entorno**:
   ```powershell
   # Reemplaza con tu ruta real
   [System.Environment]::SetEnvironmentVariable("PROTOC", "C:\tools\protoc\bin\protoc.exe", "User")
   ```

6. **Cierra y vuelve a abrir PowerShell**

7. **Verifica**:
   ```powershell
   protoc --version
   ```

   **Esperado**: `libprotoc 3.25.0` o similar

### Opción C: Solo Variable de Entorno (Más Fácil)

Si no quieres modificar el PATH global:

1. Descarga y extrae `protoc.exe` a una carpeta (ej: `C:\tools\protoc\bin\protoc.exe`)

2. **En cada nueva terminal**, antes de compilar:
   ```powershell
   $env:PROTOC = "C:\tools\protoc\bin\protoc.exe"
   ```

   O hazlo permanente (como se muestra en Opción B paso 5)

---

## Paso 3: Instalar Just (Opcional pero Recomendado)

Una vez que tengas Rust instalado:

```powershell
cargo install just
```

**Nota**: Esto puede tardar varios minutos.

**Verifica**:
```powershell
just --version
```

**Esperado**: `just 1.25.0` o similar

---

## Paso 4: Verificar Todo Está Instalado

Ejecuta este script de verificación:

```powershell
Write-Host "=== Verificación de Instalación ===" -ForegroundColor Cyan
Write-Host ""

# Rust
Write-Host "Rust:" -ForegroundColor Yellow
try {
    $rust = rustc --version 2>&1
    Write-Host "  ✅ $rust" -ForegroundColor Green
} catch {
    Write-Host "  ❌ NO INSTALADO" -ForegroundColor Red
}

# Cargo
Write-Host "Cargo:" -ForegroundColor Yellow
try {
    $cargo = cargo --version 2>&1
    Write-Host "  ✅ $cargo" -ForegroundColor Green
} catch {
    Write-Host "  ❌ NO INSTALADO" -ForegroundColor Red
}

# Protoc
Write-Host "Protoc:" -ForegroundColor Yellow
try {
    $protoc = protoc --version 2>&1
    Write-Host "  ✅ $protoc" -ForegroundColor Green
} catch {
    Write-Host "  ❌ NO INSTALADO" -ForegroundColor Red
    Write-Host "  💡 Si instalaste protoc, configura la variable PROTOC" -ForegroundColor Yellow
    if ($env:PROTOC) {
        Write-Host "  Variable PROTOC configurada: $env:PROTOC" -ForegroundColor Cyan
    }
}

# Just
Write-Host "Just:" -ForegroundColor Yellow
try {
    $just = just --version 2>&1
    Write-Host "  ✅ $just" -ForegroundColor Green
} catch {
    Write-Host "  ⚠️  NO INSTALADO (Opcional)" -ForegroundColor Yellow
}

# Git
Write-Host "Git:" -ForegroundColor Yellow
try {
    $git = git --version 2>&1
    Write-Host "  ✅ $git" -ForegroundColor Green
} catch {
    Write-Host "  ❌ NO INSTALADO" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== Fin de Verificación ===" -ForegroundColor Cyan
```

O ejecuta los comandos manualmente:

```powershell
rustc --version
cargo --version
protoc --version
just --version  # Opcional
git --version
```

---

## Paso 5: Instalar Visual Studio Build Tools (Si es Necesario)

Rust necesita un linker. En Windows, esto viene con Visual Studio Build Tools.

### Si el instalador de Rust te lo pide:

1. **Descarga**: https://visualstudio.microsoft.com/downloads/
   - Busca "Build Tools for Visual Studio"
   - O instala Visual Studio Community completo

2. **Durante la instalación**:
   - Selecciona: "Desktop development with C++"
   - Esto instala el compilador C++ que Rust necesita

3. **Reinicia PowerShell** después de instalar

---

## Paso 6: Compilar el Proyecto

### Primera vez (importante):

```powershell
# Asegúrate de estar en el directorio correcto
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Si configuraste PROTOC como variable de entorno temporal, configúrala ahora:
# $env:PROTOC = "C:\ruta\a\protoc.exe"

# Limpiar compilaciones anteriores (opcional)
cargo clean

# Compilar (esto puede tardar 10-20 minutos la primera vez)
cargo build -p dedicated_server
```

### ¿Qué está pasando?

1. **Descarga dependencias**: Cargo descarga todas las librerías necesarias
2. **Compila dependencias**: Compila cientos de librerías de Rust
3. **Compila el proyecto**: Compila nuestro código

**Primera vez**: 10-20 minutos  
**Siguientes veces**: 1-3 minutos

### Verificar que compiló:

Deberías ver al final:
```
Finished dev [unoptimized + debuginfo] target(s) in XX.XXs
```

**Si hay errores**, compártelos y los solucionamos.

---

## Paso 7: Ejecutar el Servidor

### Opción 1: Con Just (si lo instalaste)

```powershell
just serve
```

### Opción 2: Con Cargo

```powershell
cargo run -p dedicated_server
```

### Opción 3: Ejecutar el binario directamente

```powershell
.\target\debug\dedicated_server.exe
```

### Verificar que inició:

Deberías ver logs como:
```
INFO: Server starting on port...
INFO: Database initialized
```

**IMPORTANTE**: Deja el servidor corriendo al menos 5 segundos para que las migraciones se ejecuten.

---

## Paso 8: Verificar Base de Datos

### Verificar que el archivo existe:

```powershell
Test-Path 5th-echelon.db
```

**Esperado**: `True`

### Si tienes SQLite3 instalado:

```powershell
# Ver tablas
sqlite3 5th-echelon.db ".tables"

# Ver estructura
sqlite3 5th-echelon.db ".schema game_events"
sqlite3 5th-echelon.db ".schema coop_statistics"
```

### Si NO tienes SQLite3:

Puedes verificar que el archivo se creó:
```powershell
Get-Item 5th-echelon.db | Select-Object Name, Length, LastWriteTime
```

O simplemente verifica los logs del servidor - si no hay errores de migración, todo está bien.

---

## 🎯 Plan de Acción

1. **Instala Rust** (Paso 1) - Toma ~5 minutos
2. **Instala Protoc** (Paso 2) - Toma ~5 minutos  
3. **Instala Just** (Paso 3) - Opcional, toma ~2 minutos
4. **Verifica todo** (Paso 4) - Toma 1 minuto
5. **Compila** (Paso 6) - Toma 10-20 minutos primera vez
6. **Ejecuta servidor** (Paso 7) - Toma 1 minuto
7. **Verifica BD** (Paso 8) - Toma 1 minuto

**Total estimado**: ~30-40 minutos (primera vez)

---

## ⚠️ Errores Comunes y Soluciones

### "error: linker `link.exe` not found"

**Solución**: Instala Visual Studio Build Tools (Paso 5)

### "failed to run custom build command for `prost-build`"

**Solución**: 
1. Verifica que `protoc --version` funciona
2. Si no, configura `$env:PROTOC = "C:\ruta\a\protoc.exe"`
3. Recompila

### "Could not find `Cargo.toml`"

**Solución**: Estás en el directorio incorrecto
```powershell
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
```

### "error: failed to download from ..."

**Solución**: Problema de conexión. Espera un momento y reintenta.

---

## 📞 Siguiente Paso

Una vez que hayas completado los pasos:

1. Ejecuta el script de verificación del Paso 4
2. Intenta compilar (Paso 6)
3. Si hay errores, cópialos aquí y los solucionamos
4. Si compila exitosamente, ejecuta el servidor (Paso 7)

**¿Listo para empezar?** Empieza por instalar Rust (Paso 1) y ve paso a paso. Te guío en cada error que encuentres.

