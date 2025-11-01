# 🔍 Por Qué Aparece Localhost en la Terminal

**Pregunta**: ¿Por qué cuando ejecuto `cargo run -p dedicated_server` aparecen IPs `127.0.0.1` y `0.0.0.0` en lugar de `26.99.24.153`?

**Respuesta**: El servidor usa configuraciones diferentes según cómo se inicia.

---

## 📋 Dos Formas de Ejecutar el Servidor

### 1️⃣ Desde la Terminal (`cargo run`)

**Configuración usada**: Configuración **por defecto** (hardcodeada en el código)

```rust
// Código por defecto (dedicated_server/config/src/lib.rs:77)
let server_ip = std::net::IpAddr::V4(Ipv4Addr::new(127, 0, 0, 1)); // localhost
```

**Resultado en los logs**:
```
listen: 0.0.0.0:21126              ← Escucha en todas las interfaces (correcto)
secure_server_addr: 127.0.0.1:21127 ← Anuncia localhost
SandboxUrl: "prudp:/address=127.0.0.1;port=21126" ← Anuncia localhost
```

**Problema**: El juego intenta conectarse a `127.0.0.1`, pero si tu perfil del launcher dice `26.99.24.153`, **NO coinciden**.

---

### 2️⃣ Desde el Launcher ("Server Management")

**Configuración usada**: Archivo `service.toml` modificado por el launcher

**El launcher hace esto**:
1. Lee o crea `service.toml` en la carpeta del juego (`src\SYSTEM\`)
2. **Modifica las IPs** según lo que selecciones:
   - Si seleccionas `26.99.24.153 (Radmin VPN)`, cambia todas las IPs a esa
   - Si seleccionas "All IPs", usa `0.0.0.0`
3. Guarda el archivo `service.toml`
4. Inicia el servidor con esa configuración

**Resultado en los logs** (cuando usas Radmin VPN):
```
listen: 26.99.24.153:21126
secure_server_addr: 26.99.24.153:21127
SandboxUrl: "prudp:/address=26.99.24.153;port=21126"
```

**Ventaja**: Las IPs coinciden con tu perfil del launcher.

---

## 🎯 ¿Qué Hacer?

### ✅ Opción Recomendada: Usar el Launcher

**Usa "Server Management" en el launcher**:
1. Selecciona `26.99.24.153 (Radmin VPN)`
2. Click "Start"
3. El launcher crea/modifica `service.toml` automáticamente
4. El servidor inicia con las IPs correctas

**Ventajas**:
- ✅ Las IPs se configuran automáticamente
- ✅ Coinciden con el perfil del launcher
- ✅ Todo funciona sin configuración manual

---

### 🔧 Opción Alternativa: Configurar Manualmente para Terminal

Si prefieres ejecutar desde la terminal, necesitas crear/modificar `service.toml`:

**Ubicación**: En el directorio donde ejecutas `dedicated_server.exe`
- Si ejecutas desde el proyecto: `C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon\service.toml`
- Si ejecutas desde la carpeta del juego: `C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\service.toml`

**Contenido del archivo** (para Radmin VPN):

```toml
[api_server]
ip = "26.99.24.153"
port = 50051

[quazal.service."sc_bl_auth"]
listen.ip = "26.99.24.153"
listen.port = 21126
secure_server_addr.ip = "26.99.24.153"
secure_server_addr.port = 21127

[quazal.service."sc_bl_secure"]
listen.ip = "26.99.24.153"
listen.port = 21127
settings.storage_host = "26.99.24.153:8000"

[quazal.service."onlineconfig"]
listen.ip = "26.99.24.153"
listen.port = 80
content.typed[0].values[0] = "prudp:/address=26.99.24.153;port=21126"
content.typed[1].values[0] = "26.99.24.153:21126"

[quazal.service."content"]
listen.ip = "26.99.24.153"
listen.port = 8000
```

**Problema**: Este formato TOML es complejo y puede cambiar. Es más fácil usar el launcher.

---

## 📊 Comparación

| Aspecto | Terminal (`cargo run`) | Launcher ("Server Management") |
|---------|------------------------|--------------------------------|
| Configuración | Por defecto (localhost) | Modifica `service.toml` |
| IP en logs | `127.0.0.1` | `26.99.24.153` (o la que selecciones) |
| Coincidencia con perfil | ❌ Solo si perfil usa `127.0.0.1` | ✅ Siempre coincide |
| Facilidad | Manual (necesitas crear `service.toml`) | Automático |
| Recomendado | ❌ No (solo para debugging) | ✅ Sí |

---

## 🔍 Verificar qué Configuración Está Usando

### Si ejecutas desde terminal:

```powershell
# Ver si existe service.toml
Test-Path "service.toml"

# Ver su contenido
Get-Content "service.toml"
```

Si **NO existe** `service.toml`, el servidor usa la configuración por defecto (localhost).

### Si ejecutas desde el launcher:

El launcher crea `service.toml` en:
```
C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM\service.toml
```

Puedes ver su contenido para verificar las IPs configuradas.

---

## ✅ Recomendación Final

**Usa el launcher ("Server Management")** para iniciar el servidor:

1. Es más fácil (configuración automática)
2. Las IPs siempre coinciden con tu perfil
3. No necesitas crear archivos manualmente
4. Funciona correctamente para jugar en coop

**Solo usa la terminal** (`cargo run`) si:
- Estás haciendo debugging
- Quieres ver logs detallados en la terminal
- Estás probando el servidor sin el juego

---

## 🚨 Nota Importante

**Los logs que muestras son correctos**. El servidor desde la terminal **SÍ está funcionando**, pero anuncia `127.0.0.1`. 

**El problema no es el servidor**, sino que:
1. El servidor anuncia `127.0.0.1`
2. Tu perfil del launcher probablemente dice `26.99.24.153`
3. **No coinciden** → El juego no se conecta

**Solución**: Usa el launcher para iniciar el servidor, así ambas IPs coinciden automáticamente.

