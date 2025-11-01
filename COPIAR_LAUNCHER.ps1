# Script para copiar launcher a la carpeta del juego
# Ejecuta: .\COPIAR_LAUNCHER.ps1

# Ruta encontrada automáticamente
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

Write-Host "Verificando..." -ForegroundColor Cyan

# Verificar que el juego existe
if (-not (Test-Path "$gameDir\Blacklist_game.exe")) {
    Write-Host "Error: No se encontró Blacklist_game.exe en:" -ForegroundColor Red
    Write-Host "$gameDir" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Verifica que el juego está instalado correctamente" -ForegroundColor Yellow
    exit 1
}

Write-Host "Ruta encontrada: $gameDir" -ForegroundColor Green
Write-Host ""

# Buscar launcher compilado
$launcherSource = $null
if (Test-Path "target\debug\launcher.exe") {
    $launcherSource = "target\debug\launcher.exe"
    Write-Host "Usando launcher debug" -ForegroundColor Cyan
} elseif (Test-Path "target\release\launcher.exe") {
    $launcherSource = "target\release\launcher.exe"
    Write-Host "Usando launcher release" -ForegroundColor Cyan
} else {
    Write-Host "Error: No se encuentra launcher.exe compilado" -ForegroundColor Red
    Write-Host "Compila primero con: cargo build -p launcher" -ForegroundColor Yellow
    exit 1
}

# Copiar launcher
Write-Host "Copiando launcher..." -ForegroundColor Cyan
try {
    Copy-Item $launcherSource -Destination "$gameDir\launcher.exe" -Force
    Write-Host "Launcher copiado exitosamente!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Para ejecutar:" -ForegroundColor Cyan
    Write-Host "  cd '$gameDir'" -ForegroundColor White
    Write-Host "  .\launcher.exe" -ForegroundColor White
} catch {
    Write-Host "Error al copiar: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Solución: Ejecuta PowerShell como Administrador" -ForegroundColor Yellow
}

