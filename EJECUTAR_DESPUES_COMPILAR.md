# ✅ Pasos Después de Compilar el Launcher

Una vez que el launcher se compiló exitosamente con `embed-dll`, sigue estos pasos:

---

## Paso 1: Copiar el Launcher (Si No se Copió Automáticamente)

Ejecuta en PowerShell:

```powershell
# Navegar al proyecto
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Copiar launcher
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Copy-Item "target\release\launcher.exe" -Destination "$gameDir\launcher.exe" -Force

# Verificar
Test-Path "$gameDir\launcher.exe"
# Debe retornar: True
```

---

## Paso 2: Ejecutar el Launcher (Primera Vez)

```powershell
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
.\launcher.exe
```

**La primera vez que ejecutas el launcher**:
- Busca `uplay_r1_loader.dll` en la carpeta del juego
- Hace backup: `uplay_r1_loader.orig.dll` (si no existe)
- Descomprime el DLL embebido y lo escribe como `uplay_r1_loader.dll`

**Si el launcher da PANIC**, verifica que `uplay_r1_loader.dll` existe en la carpeta.

---

## Paso 3: Verificar Versión del DLL en el Launcher

En el launcher, busca en la parte superior:

```
Installed DLL Version: [número]
```

**✅ Si muestra un número** (ej: `0.2.5`): El DLL está instalado correctamente

**❌ Si muestra `0.0.0`**: El DLL NO se desplegó correctamente

---

## Paso 4: Configurar Perfil y Probar

1. **En el launcher**, ve a "Join Server" o menú de perfiles
2. **Crea o edita un perfil**:
   - Server: `26.99.24.153`
   - Adapter: `Any adapter`
   - Username: [tu usuario]
   - Password: [tu contraseña]
3. **Guarda** el perfil
4. **Selecciona** el perfil
5. **Click "Launch"** para iniciar el juego

---

## Paso 5: Observar Logs del Servidor

**Con el servidor corriendo** (en otra terminal), observa los logs cuando:
1. Abres el juego desde el launcher
2. Intentas crear una partida online

**Debes ver**:
```
INFO: GET request to /OnlineConfigService.svc/GetOnlineConfig
INFO: New client connected
INFO: LoginEx attempt by [usuario]
INFO: login successful for [usuario]
```

**Si intentas crear partida**, deberías ver:
```
INFO: Client creates session: ...
```

---

## 🚨 Si el Launcher Muestra "Installed DLL Version: 0.0.0"

El DLL no se desplegó. **Solución manual**:

```powershell
# Compilar hooks como DLL
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
cargo build -p hooks --target i686-pc-windows-msvc --release --target-dir target_i686

# Copiar DLL manualmente
$dllPath = "target_i686\i686-pc-windows-msvc\release\uplay_r1_loader.dll"
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

# Backup del original
if (-not (Test-Path "$gameDir\uplay_r1_loader.orig.dll")) {
    Copy-Item "$gameDir\uplay_r1_loader.dll" -Destination "$gameDir\uplay_r1_loader.orig.dll" -ErrorAction SilentlyContinue
}

# Copiar nuevo DLL
Copy-Item $dllPath -Destination "$gameDir\uplay_r1_loader.dll" -Force

Write-Host "✅ DLL instalado manualmente" -ForegroundColor Green
```

---

## ✅ Checklist Final

- [ ] Launcher compilado con `--features embed-dll`
- [ ] Launcher copiado a `src\SYSTEM\`
- [ ] Launcher ejecutado al menos una vez
- [ ] Launcher muestra "Installed DLL Version: [número]" (NO `0.0.0`)
- [ ] Servidor está corriendo (logs visibles)
- [ ] Perfil configurado con Server: `26.99.24.153`
- [ ] Juego iniciado desde el launcher
- [ ] Logs del servidor muestran actividad cuando abres el juego

---

## 📝 Próximos Pasos

1. **Ejecuta el launcher** y verifica la versión del DLL
2. **Configura tu perfil** (Server: `26.99.24.153`)
3. **Inicia el juego** desde el launcher
4. **Observa los logs del servidor** para ver si se conecta
5. **Intenta crear una partida online** y observa los logs

**Si todo está bien**, deberías poder crear partidas online sin el error "El servicio de Splinter Cell Blacklist no está disponible".

