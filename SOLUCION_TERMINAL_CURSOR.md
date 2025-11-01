# 🔧 Solución: Terminal en Cursor

## Problema

Todo está instalado correctamente en PowerShell, pero la terminal de Cursor usa Git Bash que no tiene acceso al PATH de Windows.

## ✅ Solución: Cambiar Terminal en Cursor

### Opción 1: Cambiar Terminal Predeterminada

1. En Cursor, presiona `Ctrl + Shift + P`
2. Busca: `Terminal: Select Default Profile`
3. Selecciona: **PowerShell** (o `PowerShell Core` si aparece)

### Opción 2: Abrir Nueva Terminal PowerShell

1. En Cursor, presiona `Ctrl + Shift + P`
2. Busca: `Terminal: Create New Terminal`
3. O haz click en el menú desplegable de la terminal (botón `+` → selecciona PowerShell)

### Opción 3: Abrir Terminal PowerShell con Comando

1. En Cursor, presiona `` Ctrl + ` `` (backtick) para abrir terminal
2. Click en el menú desplegable (tres líneas o `+`)
3. Selecciona: **PowerShell**

## Verificar

Después de cambiar, ejecuta:

```powershell
cargo --version
rustc --version
protoc --version
```

Deberías ver las versiones correctas.

---

## Alternativa: Compilar desde PowerShell Normal

Si prefieres no cambiar la terminal de Cursor:

1. Abre PowerShell normal (fuera de Cursor)
2. Navega al proyecto:
   ```powershell
   cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon
   ```
3. Ejecuta comandos desde ahí:
   ```powershell
   cargo build -p dedicated_server
   ```

---

## Compilar Ahora

Una vez que tengas PowerShell en Cursor (o uses PowerShell normal):

```powershell
# Navegar al proyecto (si no estás ya ahí)
cd C:\Users\MainorDavidAguilar\Documents\GitHub\5th-echelon

# Compilar
cargo build -p dedicated_server
```

**Primera vez**: Tardará 10-20 minutos descargando dependencias.

