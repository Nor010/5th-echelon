# 🔍 Verificar y Cerrar Procesos en Puerto 80

**Problema**: Hay dos procesos escuchando en el puerto 80, lo cual puede causar conflictos.

---

## Paso 1: Identificar los Procesos

Ejecuta en PowerShell (como Administrador):

```powershell
# Ver qué procesos están usando el puerto 80
netstat -ano | Select-String ":80 " | Select-String "LISTENING"

# Identificar los procesos
Get-Process -Id 3636 | Select-Object Id, ProcessName, Path
Get-Process -Id 29468 | Select-Object Id, ProcessName, Path
```

Esto te dirá qué programas están usando el puerto 80.

---

## Paso 2: Cerrar Procesos Conflictuantes

Si uno de los procesos NO es tu servidor, ciérralo:

```powershell
# Cerrar proceso 3636 (reemplaza con el PID correcto)
taskkill /F /PID 3636

# O cerrar proceso 29468
taskkill /F /PID 29468
```

**⚠️ IMPORTANTE**: Solo cierra procesos que NO sean tu `dedicated_server.exe`.

---

## Paso 3: Reiniciar el Servidor

Después de cerrar procesos conflictuantes:

1. Cierra el servidor actual (Ctrl+C)
2. Reinicia el servidor:
   ```powershell
   cargo run -p dedicated_server --release
   ```
3. Verifica que solo UN proceso escucha en el puerto 80:
   ```powershell
   netstat -ano | Select-String ":80 " | Select-String "LISTENING"
   ```

