# Script de Verificación de Instalación
# Ejecuta en PowerShell: .\verificar-instalacion.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Verificación de Instalación" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$todoOk = $true

# 1. Rust
Write-Host "[1/5] Verificando Rust..." -ForegroundColor Yellow
try {
    $rust = rustc --version 2>&1 | Out-String
    Write-Host "  ✅ Rust instalado: $rust" -ForegroundColor Green
}
catch {
    Write-Host "  ❌ Rust NO instalado" -ForegroundColor Red
    Write-Host "     Instala desde: https://rustup.rs/" -ForegroundColor Yellow
    $todoOk = $false
}

Write-Host ""

# 2. Cargo
Write-Host "[2/5] Verificando Cargo..." -ForegroundColor Yellow
try {
    $cargo = cargo --version 2>&1 | Out-String
    Write-Host "  ✅ Cargo instalado: $cargo" -ForegroundColor Green
}
catch {
    Write-Host "  ❌ Cargo NO instalado (debería venir con Rust)" -ForegroundColor Red
    $todoOk = $false
}

Write-Host ""

# 3. Protoc
Write-Host "[3/5] Verificando Protoc..." -ForegroundColor Yellow
try {
    $protoc = protoc --version 2>&1 | Out-String
    Write-Host "  ✅ Protoc instalado: $protoc" -ForegroundColor Green
}
catch {
    Write-Host "  ❌ Protoc NO encontrado en PATH" -ForegroundColor Red
    if ($env:PROTOC) {
        Write-Host "  ℹ️  Variable PROTOC configurada: $env:PROTOC" -ForegroundColor Cyan
        if (Test-Path $env:PROTOC) {
            Write-Host "  ✅ Archivo existe" -ForegroundColor Green
        }
        else {
            Write-Host "  ❌ Archivo NO existe en la ruta especificada" -ForegroundColor Red
            $todoOk = $false
        }
    }
    else {
        Write-Host "  ⚠️  Variable PROTOC no configurada" -ForegroundColor Yellow
        Write-Host "     Descarga desde: https://github.com/protocolbuffers/protobuf/releases" -ForegroundColor Yellow
        Write-Host "     O configura: `$env:PROTOC = 'C:\ruta\a\protoc.exe'" -ForegroundColor Yellow
        $todoOk = $false
    }
}

Write-Host ""

# 4. Just (opcional)
Write-Host "[4/5] Verificando Just (opcional)..." -ForegroundColor Yellow
try {
    $just = just --version 2>&1 | Out-String
    Write-Host "  ✅ Just instalado: $just" -ForegroundColor Green
}
catch {
    Write-Host "  ⚠️  Just NO instalado (opcional, instala con: cargo install just)" -ForegroundColor Yellow
}

Write-Host ""

# 5. Git
Write-Host "[5/5] Verificando Git..." -ForegroundColor Yellow
try {
    $git = git --version 2>&1 | Out-String
    Write-Host "  ✅ Git instalado: $git" -ForegroundColor Green
}
catch {
    Write-Host "  ❌ Git NO instalado" -ForegroundColor Red
    $todoOk = $false
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

# Resumen
if ($todoOk) {
    Write-Host "✅ Todo listo para compilar!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Próximos pasos:" -ForegroundColor Cyan
    Write-Host "  1. cargo build -p dedicated_server" -ForegroundColor White
    Write-Host "  2. cargo run -p dedicated_server" -ForegroundColor White
}
else {
    Write-Host "❌ Hay componentes faltantes" -ForegroundColor Red
    Write-Host ""
    Write-Host "Instala los componentes faltantes antes de continuar." -ForegroundColor Yellow
    Write-Host "Ver INSTALACION_WINDOWS.md para instrucciones detalladas." -ForegroundColor Yellow
}

Write-Host ""

