# Script para verificar y compilar el launcher con DLL embebido
# Ejecuta este script desde el directorio del proyecto

$projectDir = $PSScriptRoot
if (-not $projectDir) {
    $projectDir = Get-Location
}

$gameDir = "C:\Program Files (x86)\Steam\steamapps\common\Tom Clancy's Splinter Cell Blacklist\src\SYSTEM"

Write-Host "🔍 Verificando archivos necesarios..." -ForegroundColor Cyan

# Verificar que existe uplay_r1_loader.dll original
if (-not (Test-Path "$gameDir\uplay_r1_loader.dll")) {
    Write-Host "❌ Error: uplay_r1_loader.dll no encontrado en:" -ForegroundColor Red
    Write-Host "   $gameDir" -ForegroundColor Yellow
    Write-Host "`nEste archivo viene con el juego original. Si falta:" -ForegroundColor Yellow
    Write-Host "   1. Verifica que el juego está instalado correctamente" -ForegroundColor Yellow
    Write-Host "   2. O reinstala el juego" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ uplay_r1_loader.dll encontrado" -ForegroundColor Green

# Verificar launcher actual
$launcherPath = "$gameDir\launcher.exe"
if (Test-Path $launcherPath) {
    Write-Host "✅ launcher.exe encontrado" -ForegroundColor Green
}
else {
    Write-Host "⚠️  launcher.exe no encontrado (se copiará después de compilar)" -ForegroundColor Yellow
}

Write-Host "`n🔨 Compilando launcher con DLL embebido..." -ForegroundColor Cyan
Write-Host "Esto puede tomar varios minutos..." -ForegroundColor Yellow

# Compilar launcher con embed-dll
$buildOutput = cargo build -p launcher --release --features embed-dll 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error al compilar launcher" -ForegroundColor Red
    Write-Host $buildOutput -ForegroundColor Red
    exit 1
}

Write-Host "✅ Launcher compilado exitosamente" -ForegroundColor Green

# Copiar launcher a la carpeta del juego
Write-Host "`n📦 Copiando launcher a la carpeta del juego..." -ForegroundColor Cyan

try {
    Copy-Item "$projectDir\target\release\launcher.exe" -Destination "$gameDir\launcher.exe" -Force
    Write-Host "✅ Launcher copiado exitosamente" -ForegroundColor Green
}
catch {
    Write-Host "❌ Error al copiar launcher: $_" -ForegroundColor Red
    Write-Host "Intenta copiar manualmente:" -ForegroundColor Yellow
    Write-Host "   Copy-Item `"$projectDir\target\release\launcher.exe`" -Destination `"$gameDir\launcher.exe`" -Force" -ForegroundColor Yellow
    exit 1
}

Write-Host "`n✅ Proceso completado!" -ForegroundColor Green
Write-Host "`n📋 Próximos pasos:" -ForegroundColor Cyan
Write-Host "   1. Ejecuta el launcher: cd `"$gameDir`" ; .\launcher.exe" -ForegroundColor Yellow
Write-Host "   2. Verifica que muestra 'Installed DLL Version: [número]' (NO 0.0.0)" -ForegroundColor Yellow
Write-Host "   3. Si muestra 0.0.0, el DLL no se desplegó. Verifica permisos de escritura." -ForegroundColor Yellow
Write-Host "`n💡 El launcher desplegará automáticamente uplay_r1_loader.dll la primera vez que lo ejecutes." -ForegroundColor Cyan

