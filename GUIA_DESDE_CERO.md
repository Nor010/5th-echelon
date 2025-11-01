# 🚀 Guía Completa - Instalación y Ejecución Desde Cero

Esta guía te llevará paso a paso desde tener nada instalado hasta ejecutar el servidor con las estadísticas coop funcionando.

---

## 📋 Tabla de Contenidos

1. [Requisitos](#requisitos)
2. [Paso 1: Instalar Rust](#paso-1-instalar-rust)
3. [Paso 2: Instalar Protobuf Compiler](#paso-2-instalar-protobuf-compiler)
4. [Paso 3: Instalar Just](#paso-3-instalar-just)
5. [Paso 4: Verificar Instalación](#paso-4-verificar-instalación)
6. [Paso 5: Compilar el Proyecto](#paso-5-compilar-el-proyecto)
7. [Paso 6: Ejecutar el Servidor](#paso-6-ejecutar-el-servidor)
8. [Paso 7: Verificar Base de Datos](#paso-7-verificar-base-de-datos)
9. [Troubleshooting](#troubleshooting)

---

## Requisitos

Necesitas instalar:

1. **Rust** - Compilador del lenguaje (con cargo)
2. **Protobuf Compiler (protoc)** - Para compilar protocolos
3. **Just** (opcional pero recomendado) - Ejecutor de comandos
4. **SQLite3** (opcional) - Para verificar base de datos manualmente
5. **Git** (debería estar instalado si clonaste el repo)

---

## Paso 1: Instalar Rust

### Windows

1. Descarga el instalador desde: https://rustup.rs/
   - O ejecuta en PowerShell:
   ```powershell
   # Descargar e instalar
   Invoke-WebRequest -Uri "https://win.rustup.rs/x86_64" -OutFile "rustup-init.exe"
   .\rustup-init.exe
   ```

2. Sigue el instalador (presiona Enter para usar opciones por defecto)

3. Reinicia tu terminal/PowerShell

4. Verifica la instalación:
   ```bash
   rustc --version
   cargo --version
   ```

### Verificar Rust

Ejecuta este comando y dime qué ves:

```bash
rustc --version
```

**Esperado**: Algo como `rustc 1.85.0-nightly (d117b7f21 2024-12-31)` o similar

---

## Paso 2: Instalar Protobuf Compiler

### Windows

1. **Opción A - Usando Chocolatey** (si lo tienes):
   ```powershell
   choco install protoc
   ```

2. **Opción B - Descarga Manual**:
   - Ve a: https://github.com/protocolbuffers/protobuf/releases/latest
   - Descarga: `protoc-X.X.X-win64.zip` (donde X.X.X es la versión)
   - Extrae el ZIP
   - Copia `bin/protoc.exe` a una carpeta en tu PATH (ej: `C:\Windows\System32`)
     - O agrega la carpeta `bin` a tu PATH de Windows

3. **Opción C - Variable de Entorno** (más fácil):
   - Extrae `protoc.exe` a una carpeta (ej: `C:\tools\protoc`)
   - Agrega la variable de entorno `PROTOC` apuntando a `C:\tools\protoc\protoc.exe`
   - En PowerShell:
   ```powershell
   # Temporal (esta sesión)
   $env:PROTOC = "C:\ruta\a\protoc\protoc.exe"
   
   # Permanente (Windows)
   [System.Environment]::SetEnvironmentVariable("PROTOC", "C:\ruta\a\protoc\protoc.exe", "User")
   ```

### Verificar Protoc

```bash
protoc --version
```

**Esperado**: Algo como `libprotoc 3.25.0` o similar

---

## Paso 3: Instalar Just

Just es una herramienta de línea de comandos (similar a make) que simplifica la ejecución de comandos.

### Windows

```bash
cargo install just
```

Este comando puede tardar varios minutos.

### Verificar Just

```bash
just --version
```

**Esperado**: Algo como `just 1.25.0` o similar

---

## Paso 4: Verificar Instalación

Ejecuta estos comandos uno por uno y verifica que todos funcionan:

```bash
# 1. Rust
rustc --version
cargo --version

# 2. Protoc
protoc --version

# 3. Just (si lo instalaste)
just --version

# 4. Git (debería estar)
git --version

# 5. Verificar que estás en el directorio correcto
pwd
# Debería mostrar: C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
```

---

## Paso 5: Compilar el Proyecto

### Primera Vez (Limpieza)

```bash
# Limpiar compilaciones anteriores (opcional pero recomendado)
cargo clean

# Compilar el proyecto (esto puede tardar 5-15 minutos la primera vez)
cargo build -p dedicated_server

# O usando just:
just serve
```

**Nota**: La primera compilación descarga todas las dependencias y puede tardar mucho tiempo.

### Verificar que Compiló

Si no hay errores, deberías ver algo como:
```
Finished dev [unoptimized + debuginfo] target(s) in XX.XXs
```

---

## Paso 6: Ejecutar el Servidor

### Opción 1: Con Just (Recomendado)

```bash
just serve
```

### Opción 2: Con Cargo

```bash
cargo run -p dedicated_server
```

### Opción 3: Ejecutar el Binario Directamente

```bash
# Debug
.\target\debug\dedicated_server.exe

# O Release (si compilaste en release)
.\target\release\dedicated_server.exe
```

### Verificar que el Servidor Inició

Deberías ver en los logs algo como:
```
INFO: Server starting...
INFO: Database initialized
```

**IMPORTANTE**: El servidor debe ejecutarse al menos una vez para que las migraciones se ejecuten.

---

## Paso 7: Verificar Base de Datos

### Opción 1: Con SQLite3 (si lo tienes instalado)

1. **Instalar SQLite3** (si no lo tienes):
   - Descarga desde: https://www.sqlite.org/download.html
   - O usando Chocolatey: `choco install sqlite`

2. **Verificar que la base de datos se creó**:
   ```bash
   # Verificar que existe el archivo
   ls 5th-echelon.db
   # o en PowerShell:
   Test-Path 5th-echelon.db
   ```

3. **Verificar tablas**:
   ```bash
   sqlite3 5th-echelon.db ".tables"
   ```
   
   **Esperado**: Deberías ver `game_events` y `coop_statistics` en la lista

4. **Ver estructura de tablas**:
   ```bash
   sqlite3 5th-echelon.db ".schema game_events"
   sqlite3 5th-echelon.db ".schema coop_statistics"
   ```

### Opción 2: Sin SQLite3 (Verificar con Rust)

Puedes crear un script temporal para verificar:

```bash
# Esto ejecutará una consulta SQL desde Rust
cargo run -p dedicated_server --bin verify_db
```

O mejor, verifica los logs del servidor - si ves errores de migración, habrá problemas.

---

## Troubleshooting

### Error: "rustc: command not found"

**Solución**: Rust no está instalado o no está en PATH
- Instala Rust desde https://rustup.rs/
- Reinicia la terminal después de instalar

### Error: "protoc: command not found"

**Solución**: 
- Verifica que `protoc.exe` esté en tu PATH
- O configura variable de entorno `PROTOC`:
  ```powershell
  $env:PROTOC = "C:\ruta\completa\a\protoc.exe"
  ```

### Error: "linker not found" o errores de compilación

**Solución**: Necesitas Visual Studio Build Tools
- Descarga desde: https://visualstudio.microsoft.com/downloads/
- Instala "Desktop development with C++" workload
- O instala solo los componentes mínimos desde: https://visualstudio.microsoft.com/visual-cpp-build-tools/

### Error: "failed to run custom build command for `prost-build`"

**Solución**: 
- Verifica que `protoc` está instalado y accesible
- Verifica la variable de entorno `PROTOC`

### Error: "No such file or directory: 5th-echelon.db"

**Causa**: El servidor no se ha ejecutado aún o hubo un error
**Solución**: 
- Ejecuta el servidor al menos una vez: `just serve`
- Debe ejecutarse en el mismo directorio donde está el código

### Error: "table game_events already exists"

**Causa**: Normal - la migración intenta crear tablas que ya existen
**Solución**: No es un error crítico, se puede ignorar

### Error: "migration failed"

**Solución**:
1. Elimina la base de datos: `rm 5th-echelon.db` (o borra el archivo)
2. Reinicia el servidor
3. Las migraciones se ejecutarán de nuevo

---

## ✅ Checklist de Verificación

Marca cada paso cuando lo completes:

- [ ] Rust instalado (`rustc --version` funciona)
- [ ] Cargo instalado (`cargo --version` funciona)
- [ ] Protoc instalado (`protoc --version` funciona)
- [ ] Just instalado (`just --version` funciona) - Opcional
- [ ] Proyecto compila (`cargo build -p dedicated_server` sin errores)
- [ ] Servidor ejecuta (`just serve` inicia sin errores)
- [ ] Base de datos creada (`5th-echelon.db` existe)
- [ ] Tablas creadas (verificar con `sqlite3` o en logs)

---

## 📝 Comandos de Referencia Rápida

```bash
# Verificar instalaciones
rustc --version
cargo --version
protoc --version
just --version

# Limpiar y compilar
cargo clean
cargo build -p dedicated_server

# Ejecutar servidor
just serve

# Verificar base de datos (si tienes sqlite3)
sqlite3 5th-echelon.db ".tables"
```

---

## 🎯 Siguiente Paso

Una vez que todo esté funcionando:
1. Ejecuta el servidor
2. Conéctate con el launcher
3. Crea una sesión coop
4. Juega y verifica los logs
5. Consulta la base de datos para ver estadísticas

---

¿Necesitas ayuda con algún paso específico? Ejecuta los comandos de verificación y dime qué ves.

