# Script para configurar PATH en la terminal de Cursor
# Ejecuta este script en la terminal de PowerShell de Cursor

Write-Host "Configurando PATH para Rust/Cargo en esta sesión..." -ForegroundColor Cyan

# Ubicaciones comunes de Rust
$rustPaths = @(
    "$env:USERPROFILE\.cargo\bin",
    "C:\Users\$env:USERNAME\.cargo\bin",
    "$env:LOCALAPPDATA\Programs\Rust\bin"
)

$rustFound = $false

foreach ($path in $rustPaths) {
    if (Test-Path "$path\rustc.exe") {
        Write-Host "✅ Rust encontrado en: $path" -ForegroundColor Green
        
        if ($env:PATH -notlike "*$path*") {
            $env:PATH = "$path;$env:PATH"
            Write-Host "✅ PATH actualizado para esta sesión" -ForegroundColor Green
            $rustFound = $true
        }
        else {
            Write-Host "✅ PATH ya contiene esta ruta" -ForegroundColor Yellow
            $rustFound = $true
        }
        break
    }
}

if (-not $rustFound) {
    Write-Host "❌ Rust no encontrado en ubicaciones estándar" -ForegroundColor Red
    Write-Host ""
    Write-Host "Buscando en otras ubicaciones..." -ForegroundColor Yellow
    
    # Buscar rustc.exe en todo el sistema (puede tardar)
    $possibleLocations = @(
        "C:\Program Files\Rust",
        "C:\Program Files (x86)\Rust",
        "$env:LOCALAPPDATA\Programs"
    )
    
    foreach ($location in $possibleLocations) {
        if (Test-Path $location) {
            $rustc = Get-ChildItem -Path $location -Filter "rustc.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($rustc) {
                $cargoPath = Split-Path $rustc.DirectoryName -Parent
                if ($env:PATH -notlike "*$cargoPath*") {
                    $env:PATH = "$cargoPath;$env:PATH"
                    Write-Host "✅ Rust encontrado en: $cargoPath" -ForegroundColor Green
                    $rustFound = $true
                    break
                }
            }
        }
    }
}

if ($rustFound) {
    Write-Host ""
    Write-Host "Verificando instalación..." -ForegroundColor Cyan
    Write-Host ""
    
    # Verificar comandos
    $commands = @("rustc", "cargo", "rustup")
    foreach ($cmd in $commands) {
        try {
            $version = & $cmd --version 2>&1
            Write-Host "✅ $cmd`: $version" -ForegroundColor Green
        }
        catch {
            Write-Host "⚠️  $cmd no funciona aún" -ForegroundColor Yellow
        }
    }
    
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "✅ PATH configurado para esta sesión" -ForegroundColor Green
    Write-Host ""
    Write-Host "NOTA: Esto solo dura para esta sesión de PowerShell." -ForegroundColor Yellow
    Write-Host "Si cierras y vuelves a abrir, necesitarás ejecutar esto de nuevo." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Para hacerlo permanente, agrega al PATH del sistema:" -ForegroundColor Cyan
    Write-Host "  $env:USERPROFILE\.cargo\bin" -ForegroundColor White
    Write-Host ""
}
else {
    Write-Host ""
    Write-Host "❌ No se pudo encontrar Rust automáticamente" -ForegroundColor Red
    Write-Host ""
    Write-Host "Por favor, ejecuta esto manualmente:" -ForegroundColor Yellow
    Write-Host "  `$env:PATH = `"C:\ruta\a\cargo\bin;`$env:PATH`"" -ForegroundColor White
    Write-Host ""
    Write-Host "O busca manualmente dónde está rustc.exe" -ForegroundColor Yellow
}

