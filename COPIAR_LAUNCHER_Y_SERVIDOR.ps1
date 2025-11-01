# Script para copiar launcher.exe y dedicated_server.exe a la carpeta del juego
# Ejecuta este script desde el directorio del proyecto

$projectDir = $PSScriptRoot
if (-not $projectDir) {
    $projectDir = Get-Location
}

# Buscar automáticamente la carpeta del juego
Write-Host "🔍 Buscando instalación del juego..." -ForegroundColor Cyan

$gameExe = Get-ChildItem -Path "C:\Program Files (x86)\Steam\steamapps\common" -Filter "Blacklist_game.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1

if (-not $gameExe) {
    # Buscar también en Ubisoft Connect
    $gameExe = Get-ChildItem -Path "C:\Program Files (x86)\Ubisoft" -Filter "Blacklist_game.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
}

if (-not $gameExe) {
    Write-Host "❌ No se encontró Blacklist_game.exe" -ForegroundColor Red
    Write-Host "Por favor, ingresa manualmente la ruta a src\SYSTEM del juego:" -ForegroundColor Yellow
    $gameDir = Read-Host "Ruta completa"
}
else {
    $gameDir = $gameExe.DirectoryName
    Write-Host "✅ Juego encontrado en: $gameDir" -ForegroundColor Green
}

# Verificar que existe Blacklist_game.exe
if (-not (Test-Path "$gameDir\Blacklist_game.exe")) {
    Write-Host "❌ Error: No se encontró Blacklist_game.exe en: $gameDir" -ForegroundColor Red
    exit 1
}

# Rutas de los ejecutables compilados
$launcherSource = Join-Path $projectDir "target\release\launcher.exe"
$serverSource = Join-Path $projectDir "target\release\dedicated_server.exe"

# Verificar que existen los ejecutables compilados
if (-not (Test-Path $launcherSource)) {
    Write-Host "⚠️  Advertencia: No se encontró launcher.exe en $launcherSource" -ForegroundColor Yellow
    Write-Host "¿Compilar ahora? (S/N)" -ForegroundColor Yellow
    $response = Read-Host
    if ($response -eq "S" -or $response -eq "s") {
        Write-Host "🔨 Compilando launcher..." -ForegroundColor Cyan
        cargo build -p launcher --release
        if (-not (Test-Path $launcherSource)) {
            Write-Host "❌ Error al compilar launcher" -ForegroundColor Red
            exit 1
        }
    }
    else {
        Write-Host "❌ No se puede continuar sin launcher.exe" -ForegroundColor Red
        exit 1
    }
}

if (-not (Test-Path $serverSource)) {
    Write-Host "⚠️  Advertencia: No se encontró dedicated_server.exe en $serverSource" -ForegroundColor Yellow
    Write-Host "¿Compilar ahora? (S/N)" -ForegroundColor Yellow
    $response = Read-Host
    if ($response -eq "S" -or $response -eq "s") {
        Write-Host "🔨 Compilando servidor..." -ForegroundColor Cyan
        cargo build -p dedicated_server --release
        if (-not (Test-Path $serverSource)) {
            Write-Host "❌ Error al compilar servidor" -ForegroundColor Red
            exit 1
        }
    }
    else {
        Write-Host "⚠️  Continuando sin dedicated_server.exe (Server Management no funcionará)" -ForegroundColor Yellow
    }
}

# Copiar launcher
Write-Host "📦 Copiando launcher.exe..." -ForegroundColor Cyan
try {
    Copy-Item $launcherSource -Destination "$gameDir\launcher.exe" -Force
    Write-Host "✅ Launcher copiado exitosamente" -ForegroundColor Green
}
catch {
    Write-Host "❌ Error al copiar launcher: $_" -ForegroundColor Red
    exit 1
}

# Copiar servidor (si existe)
if (Test-Path $serverSource) {
    Write-Host "📦 Copiando dedicated_server.exe..." -ForegroundColor Cyan
    try {
        Copy-Item $serverSource -Destination "$gameDir\dedicated_server.exe" -Force
        Write-Host "✅ Servidor copiado exitosamente" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Error al copiar servidor: $_" -ForegroundColor Red
        exit 1
    }
}
else {
    Write-Host "⚠️  dedicated_server.exe no se copió (no está compilado)" -ForegroundColor Yellow
}

# Verificación final
Write-Host "`n🔍 Verificando archivos..." -ForegroundColor Cyan
$allGood = $true

if (Test-Path "$gameDir\Blacklist_game.exe") {
    Write-Host "✅ Blacklist_game.exe encontrado" -ForegroundColor Green
}
else {
    Write-Host "❌ Blacklist_game.exe NO encontrado" -ForegroundColor Red
    $allGood = $false
}

if (Test-Path "$gameDir\launcher.exe") {
    Write-Host "✅ launcher.exe encontrado" -ForegroundColor Green
}
else {
    Write-Host "❌ launcher.exe NO encontrado" -ForegroundColor Red
    $allGood = $false
}

if (Test-Path "$gameDir\dedicated_server.exe") {
    Write-Host "✅ dedicated_server.exe encontrado" -ForegroundColor Green
}
else {
    Write-Host "⚠️  dedicated_server.exe NO encontrado (opcional, pero necesario para Server Management)" -ForegroundColor Yellow
}

if ($allGood) {
    Write-Host "`n🎉 ¡Todo listo! Ahora puedes ejecutar el launcher desde:" -ForegroundColor Green
    Write-Host "   $gameDir\launcher.exe" -ForegroundColor Cyan
    Write-Host "`n💡 Tip: Usa 'Server Management' en el launcher para iniciar el servidor fácilmente" -ForegroundColor Yellow
}
else {
    Write-Host "`n❌ Algo salió mal. Revisa los errores arriba." -ForegroundColor Red
    exit 1
}

