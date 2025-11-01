# Script para copiar el launcher a la carpeta correcta del juego

# Ruta correcta encontrada
$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

Write-Host "Verificando ruta..." -ForegroundColor Cyan

# Verificar que existe Blacklist_game.exe
if (Test-Path "$gameDir\Blacklist_game.exe") {
    Write-Host "✅ Ruta correcta encontrada: $gameDir" -ForegroundColor Green
    Write-Host ""
    
    # Verificar que el launcher existe
    if (Test-Path "target\debug\launcher.exe") {
        Write-Host "Copiando launcher..." -ForegroundColor Cyan
        Copy-Item "target\debug\launcher.exe" -Destination "$gameDir\launcher.exe" -Force
        Write-Host "✅ Launcher copiado exitosamente" -ForegroundColor Green
    } elseif (Test-Path "target\release\launcher.exe") {
        Write-Host "Copiando launcher (release)..." -ForegroundColor Cyan
        Copy-Item "target\release\launcher.exe" -Destination "$gameDir\launcher.exe" -Force
        Write-Host "✅ Launcher copiado exitosamente" -ForegroundColor Green
    } else {
        Write-Host "❌ No se encuentra launcher.exe" -ForegroundColor Red
        Write-Host "Compila primero: cargo build -p launcher" -ForegroundColor Yellow
        exit 1
    }
    
    # Verificar que se copió
    if (Test-Path "$gameDir\launcher.exe") {
        Write-Host ""
        Write-Host "✅ Verificación:" -ForegroundColor Green
        Write-Host "  - Blacklist_game.exe: $(Test-Path "$gameDir\Blacklist_game.exe")" -ForegroundColor White
        Write-Host "  - launcher.exe: $(Test-Path "$gameDir\launcher.exe")" -ForegroundColor White
        Write-Host ""
        Write-Host "Para ejecutar el launcher:" -ForegroundColor Cyan
        Write-Host "  cd '$gameDir'" -ForegroundColor White
        Write-Host "  .\launcher.exe" -ForegroundColor White
    }
} else {
    Write-Host "❌ No se encontró Blacklist_game.exe en: $gameDir" -ForegroundColor Red
    Write-Host "Verifica que el juego está instalado correctamente" -ForegroundColor Yellow
}

