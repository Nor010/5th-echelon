# 🔧 Solución: PATH en Terminal de Cursor

## Problema

La terminal de PowerShell en Cursor no carga el PATH de Windows correctamente, por lo que no encuentra `rustc` y `cargo`.

## ✅ Solución Rápida (Sesión Actual)

### Opción 1: Ejecutar Script Automático

En la terminal de PowerShell de Cursor, ejecuta:

```powershell
.\configurar-path-cursor.ps1
```

Este script:
- Busca dónde está instalado Rust
- Agrega la ruta al PATH de esta sesión
- Verifica que funcione

### Opción 2: Manual (Si el script no funciona)

1. **Encuentra dónde está Rust** (normalmente en):
   ```powershell
   Test-Path $env:USERPROFILE\.cargo\bin\rustc.exe
   ```

2. **Si existe, agrega al PATH**:
   ```powershell
   $env:PATH = "$env:USERPROFILE\.cargo\bin;$env:PATH"
   ```

3. **Verifica**:
   ```powershell
   rustc --version
   cargo --version
   ```

### Opción 3: Usar Ruta Completa

Si no puedes configurar el PATH, usa las rutas completas:

```powershell
# En lugar de: cargo build
& "$env:USERPROFILE\.cargo\bin\cargo.exe" build -p dedicated_server

# O configurar un alias
function cargo { & "$env:USERPROFILE\.cargo\bin\cargo.exe" $args }
function rustc { & "$env:USERPROFILE\.cargo\bin\rustc.exe" $args }
```

---

## ✅ Solución Permanente

### Agregar al PATH del Sistema

1. **Abre Configuración de Windows**:
   - Presiona `Win + R`
   - Escribe: `sysdm.cpl`
   - Enter

2. **O directamente**:
   - Click derecho en "Este equipo" → Propiedades
   - Click en "Configuración avanzada del sistema"
   - Click en "Variables de entorno"

3. **Edita PATH del Usuario**:
   - Selecciona "Path" en "Variables de usuario"
   - Click en "Editar"
   - Click en "Nuevo"
   - Agrega: `%USERPROFILE%\.cargo\bin`
   - Click en "Aceptar" en todas las ventanas

4. **Reinicia Cursor** completamente (cierra y vuelve a abrir)

5. **Verifica**:
   ```powershell
   rustc --version
   cargo --version
   ```

---

## 🚀 Compilar Ahora (Solución Temporal)

Mientras arreglas el PATH, puedes compilar así:

```powershell
# Opción A: Agregar PATH en esta sesión
$env:PATH = "$env:USERPROFILE\.cargo\bin;$env:PATH"

# Luego compilar normalmente
cargo build -p dedicated_server
```

O usar ruta completa:

```powershell
# Opción B: Ruta completa
& "$env:USERPROFILE\.cargo\bin\cargo.exe" build -p dedicated_server
```

---

## 📋 Verificación Rápida

Ejecuta esto para encontrar Rust:

```powershell
# Buscar rustc.exe
Get-ChildItem -Path $env:USERPROFILE -Filter "rustc.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName

# Verificar si está en cargo\bin
Test-Path "$env:USERPROFILE\.cargo\bin\rustc.exe"
```

Si encuentra algo, esa es la ruta que necesitas agregar al PATH.

---

## ⚡ Solución Más Rápida: Compilar desde PowerShell Normal

Si no quieres lidiar con el PATH ahora:

1. **Abre PowerShell normal** (fuera de Cursor)
2. **Navega al proyecto**:
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   ```
3. **Compila**:
   ```powershell
   cargo build -p dedicated_server
   ```

Esto funciona porque PowerShell normal carga el PATH correctamente.

---

## 🎯 Recomendación

**Corta**: Ejecuta el script `configurar-path-cursor.ps1` y compila.

**Larga**: Agrega `%USERPROFILE%\.cargo\bin` al PATH del sistema para que funcione permanentemente.

