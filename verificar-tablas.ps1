# Script para verificar tablas sin sqlite3
# Requiere: sqlite.dll o sqlite3.dll en PATH, o podemos usar .NET System.Data.SQLite

Write-Host "Verificando tablas en 5th-echelon.db..." -ForegroundColor Cyan
Write-Host ""

$dbPath = "5th-echelon.db"

if (-not (Test-Path $dbPath)) {
    Write-Host "❌ Base de datos no encontrada: $dbPath" -ForegroundColor Red
    exit 1
}

# Intentar usar System.Data.SQLite (si está disponible en .NET)
try {
    Add-Type -Path "System.Data.SQLite.dll" -ErrorAction SilentlyContinue
    $connectionString = "Data Source=$dbPath;Version=3;"
    $connection = New-Object System.Data.SQLite.SQLiteConnection($connectionString)
    $connection.Open()
    
    $command = $connection.CreateCommand()
    $command.CommandText = "SELECT name FROM sqlite_master WHERE type='table' ORDER BY name;"
    $reader = $command.ExecuteReader()
    
    $tables = @()
    while ($reader.Read()) {
        $tables += $reader.GetString(0)
    }
    
    $reader.Close()
    $connection.Close()
    
    Write-Host "✅ Tablas encontradas:" -ForegroundColor Green
    foreach ($table in $tables) {
        Write-Host "  - $table" -ForegroundColor White
    }
    
    # Verificar nuestras tablas específicas
    Write-Host ""
    if ($tables -contains "game_events") {
        Write-Host "✅ game_events existe" -ForegroundColor Green
    }
    else {
        Write-Host "❌ game_events NO existe" -ForegroundColor Red
    }
    
    if ($tables -contains "coop_statistics") {
        Write-Host "✅ coop_statistics existe" -ForegroundColor Green
    }
    else {
        Write-Host "❌ coop_statistics NO existe" -ForegroundColor Red
    }
    
}
catch {
    # Si no funciona con System.Data.SQLite, intentar método alternativo
    Write-Host "No se puede usar System.Data.SQLite. Intentando método alternativo..." -ForegroundColor Yellow
    
    # Método alternativo: usar cargo con sqlx-cli si está disponible
    Write-Host ""
    Write-Host "Para verificar las tablas, puedes:" -ForegroundColor Cyan
    Write-Host "  1. Instalar sqlite3:" -ForegroundColor White
    Write-Host "     choco install sqlite" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  2. O usar un visor de SQLite como DB Browser for SQLite:" -ForegroundColor White
    Write-Host "     https://sqlitebrowser.org/" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  3. O verificar en los logs del servidor:" -ForegroundColor White
    Write-Host "     Si no hay errores de migración, las tablas están creadas." -ForegroundColor Gray
}

