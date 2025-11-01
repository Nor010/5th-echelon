# Script para crear usuario en el servidor
# NOTA: Es más fácil usar el launcher (Método 1 en CREAR_USUARIO_CLIENTE.md)
# Este script requiere que el servidor esté corriendo y que tengas acceso a la API

param(
    [Parameter(Mandatory = $true)]
    [string]$Username,
    
    [Parameter(Mandatory = $true)]
    [string]$Password,
    
    [string]$ApiServer = "127.0.0.1:50051"
)

Write-Host "⚠️  NOTA IMPORTANTE:" -ForegroundColor Yellow
Write-Host "Este script requiere grpcurl instalado o acceso directo a la base de datos." -ForegroundColor Yellow
Write-Host ""
Write-Host "💡 MEJOR OPCIÓN: Usa el launcher para registrar automáticamente:" -ForegroundColor Cyan
Write-Host "   1. Abre el launcher en la computadora cliente" -ForegroundColor White
Write-Host "   2. Crea un perfil con Username: $Username, Password: [oculta]" -ForegroundColor White
Write-Host "   3. Configura Server: [IP del servidor]" -ForegroundColor White
Write-Host "   4. Click 'Launch'" -ForegroundColor White
Write-Host "   5. Si aparece 'User does not exist', click 'Yes' para registrar" -ForegroundColor White
Write-Host ""
Write-Host "Este método es más fácil y seguro porque maneja el hash de contraseña automáticamente." -ForegroundColor Green
Write-Host ""

# Si el usuario quiere continuar con este script de todos modos...
$continue = Read-Host "¿Quieres continuar con este script? (s/N)"
if ($continue -ne "s" -and $continue -ne "S") {
    Write-Host "Cancelado. Usa el launcher en su lugar." -ForegroundColor Yellow
    exit 0
}

Write-Host ""
Write-Host "Este script está incompleto porque requiere:" -ForegroundColor Red
Write-Host "  - grpcurl instalado, O" -ForegroundColor Yellow
Write-Host "  - Acceso directo a la base de datos con capacidad de generar hash Argon2" -ForegroundColor Yellow
Write-Host ""
Write-Host "Por favor, usa el Método 1 descrito en CREAR_USUARIO_CLIENTE.md" -ForegroundColor Green
Write-Host ""

