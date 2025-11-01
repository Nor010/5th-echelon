# 📦 Explicación: DLL Embebido y Descompresión

## ¿Qué Significa "Descomprime el DLL"?

Cuando compilas el launcher con `--features embed-dll`:

1. **Compilación del hooks**: El código de los hooks se compila como `uplay_r1_loader.dll` (32-bit)
2. **Compresión**: El DLL compilado se **comprime con Brotli** y se **embebe dentro del ejecutable** `launcher.exe`
3. **Al ejecutar el launcher por primera vez**:
   - El launcher busca `uplay_r1_loader.dll` en la carpeta del juego
   - Si lo encuentra, hace **backup** como `uplay_r1_loader.orig.dll` (para preservar el original)
   - **Descomprime** el DLL embebido desde `launcher.exe`
   - **Escribe** el DLL descomprimido como `uplay_r1_loader.dll`

## ¿Por Qué Esto?

- ✅ **Una sola copia**: Solo necesitas copiar `launcher.exe`, no el DLL separado
- ✅ **Versión correcta**: El launcher siempre despliega la versión correcta del DLL
- ✅ **Automático**: No necesitas copiar el DLL manualmente

## Estado Actual (Tu Caso)

- ✅ `uplay_r1_loader.dll` existe → El DLL está instalado
- ✅ `uplay_r1_loader.orig.dll` existe → El original está respaldado
- ✅ Launcher muestra "Installed DLL Version: 0.2.5" → El DLL es la versión correcta

**Todo está funcionando correctamente** 🎉

---

## 🔍 Verificación Técnica

Si quieres verificar manualmente que el DLL es correcto:

```powershell
# Ver detalles del DLL
cd "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"
Get-Item uplay_r1_loader.dll | Select-Object Name, Length, LastWriteTime
```

El `LastWriteTime` debería ser reciente (cuando ejecutaste el launcher por primera vez).

