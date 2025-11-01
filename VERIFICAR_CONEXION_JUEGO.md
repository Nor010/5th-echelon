# 🔍 Verificar Por Qué el Juego No Se Conecta

**Problema**: Los logs del servidor muestran conexiones exitosas, pero el juego dice "Splinter Cell Blacklist no está disponible en este momento".

---

## ✅ Paso 1: Verificar el Perfil del Launcher

**IMPORTANTE**: La IP en tu perfil DEBE ser `26.99.24.153` (la misma que el servidor).

1. En el launcher, ve a **"Join Server"** o al menú de perfiles
2. **Edita tu perfil** (`mainorlocal` según los logs)
3. **Verifica que "Server" sea exactamente**: `26.99.24.153`
   - ❌ **NO** `127.0.0.1`
   - ❌ **NO** `localhost`
   - ✅ **SÍ** `26.99.24.153`
4. **Verifica "Adapter"**: Debe ser `Any adapter` (NO Radmin VPN específico)
5. **Guarda** el perfil

---

## ✅ Paso 2: Verificar que el Juego se Inició desde el Launcher

**El juego DEBE iniciarse desde el launcher**, NO directamente.

### ✅ CORRECTO:
1. Configura el perfil (Server: `26.99.24.153`)
2. **Selecciona el perfil** en el launcher
3. Click **"Launch"** en el launcher
4. El juego se abre automáticamente

### ❌ INCORRECTO:
1. Abrir `Blacklist_game.exe` directamente
2. El juego NO tiene la configuración del servidor

**Solución**: Siempre inicia el juego desde el launcher con "Launch".

---

## ✅ Paso 3: Verificar Archivos de Configuración

Los hooks del juego guardan configuración. Verifica que apunte al servidor correcto:

### Ubicación del archivo de configuración:

```
%APPDATA%\5th-echelon\config.toml
```

O en:
```
C:\Users\[TuUsuario]\AppData\Roaming\5th-echelon\config.toml
```

### Contenido esperado:

```toml
ConfigServer = "26.99.24.153"  ← DEBE ser esta IP
ApiServer = "http://26.99.24.153:50051"  ← DEBE ser esta IP

[User]
Username = "mainorlocal"
Password = "[tu contraseña]"

[Networking]
Adapter = "Any adapter"  # o vacío
```

**Si el archivo tiene `127.0.0.1` o `localhost`**, cámbialo a `26.99.24.153`.

---

## ✅ Paso 4: Verificar que los Hooks Están Inyectados

Cuando el juego se inicia desde el launcher, deberías ver:

1. **Una ventana de consola negra** (si los hooks tienen logging habilitado)
2. **Mensajes en el servidor** cuando el juego intenta conectarse

**Si NO ves ninguna conexión en los logs del servidor cuando abres el juego**, los hooks NO están inyectados.

**Solución**:
1. Cierra el juego completamente
2. Inicia el juego DESDE el launcher (no directamente)
3. Verifica que aparezcan mensajes en los logs del servidor

---

## ✅ Paso 5: Verificar los Logs del Servidor

**Cuando inicias el juego desde el launcher**, deberías ver en los logs:

```
INFO: New client connected
INFO: Looking for protocol...
INFO: LoginEx attempt by mainorlocal
INFO: login successful for mainorlocal
```

**Si NO ves estos mensajes cuando abres el juego**, el juego NO está intentando conectarse al servidor.

**Posibles causas**:
1. El perfil usa `127.0.0.1` en lugar de `26.99.24.153`
2. El juego se inició directamente (no desde el launcher)
3. Los hooks no están inyectados

---

## ✅ Paso 6: Verificar el Adapter

**El adapter en el perfil debe ser "Any adapter"**, NO una IP específica de Radmin VPN.

**Configuración correcta**:
- ✅ Adapter: `Any adapter`
- ❌ Adapter: `26.99.24.153` o `Radmin VPN` (NO)

---

## 🔧 Solución Rápida

Si después de verificar todo lo anterior sigue sin funcionar:

### 1. Cierra completamente el juego
```
Ctrl + Alt + Del → Administrador de tareas → Cierra "Blacklist_game.exe"
```

### 2. Verifica/Edita el perfil en el launcher
```
Server: 26.99.24.153  ← DEBE ser esta IP
Adapter: Any adapter
```

### 3. Re-inicia el juego desde el launcher
- Click en "Launch" (NO abras el juego directamente)

### 4. Observa los logs del servidor
- Deberías ver mensajes de conexión inmediatamente

---

## 🎯 Checklist Completo

Antes de intentar conectarte:

- [ ] Servidor está corriendo (botón "Stop" visible en Server Management)
- [ ] Logs muestran "Listening on 26.99.24.153:21126"
- [ ] Perfil tiene Server: `26.99.24.153` (NO `127.0.0.1`)
- [ ] Perfil tiene Adapter: `Any adapter`
- [ ] Juego se inició desde el launcher (no directamente)
- [ ] Archivo `config.toml` tiene `ConfigServer = "26.99.24.153"`
- [ ] Los logs del servidor muestran actividad cuando abres el juego

---

## 🚨 Si Nada Funciona

1. **Elimina el archivo de configuración**:
   ```powershell
   Remove-Item "$env:APPDATA\5th-echelon\config.toml" -ErrorAction SilentlyContinue
   ```

2. **Vuelve a configurar el perfil** desde cero:
   - Server: `26.99.24.153`
   - Adapter: `Any adapter`

3. **Inicia el juego desde el launcher**

4. **Verifica los logs del servidor** inmediatamente después de iniciar el juego

---

## 📝 Notas Importantes

- **El juego NO puede conectarse a Uplay** si el servidor está corriendo correctamente
- **Si ves "intentando conectar con uplay"**, significa que los hooks NO están funcionando o el perfil está mal configurado
- **Los logs del servidor son la mejor herramienta** para diagnosticar: si no ves actividad cuando abres el juego, el problema está en la configuración del perfil o en cómo se inició el juego

