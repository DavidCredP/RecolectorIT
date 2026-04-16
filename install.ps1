# 1. Definir rutas
$urlZip = "https://github.com/DavidCredP/RecolectorIT/releases/download/v1.0.0/Worker.zip"
$carpetaDestino = "C:\Program Files\ITRecolector"
$rutaZipLocal = "$env:TEMP\WorkerRecolector.zip"

Write-Host "Iniciando instalacion del Worker..." -ForegroundColor Cyan

# 2. Crear la carpeta si no existe
if (-not (Test-Path $carpetaDestino)) {
    New-Item -ItemType Directory -Path $carpetaDestino | Out-Null
}

# 3. Descargar el Zip
Write-Host "Descargando archivos..."
Invoke-WebRequest -Uri $urlZip -OutFile $rutaZipLocal

# 4. Descomprimir
Write-Host "Descomprimiendo..."
Expand-Archive -Path $rutaZipLocal -DestinationPath $carpetaDestino -Force

# 5. Instalar como Servicio de Windows
Write-Host "Registrando servicio..."
$exePath = "$carpetaDestino\WinServiceRecolector.exe"
sc.exe create "ServicioRecolectorIT" binPath= $exePath start= auto

# 6. Iniciar el Servicio
Write-Host "Iniciando servicio..."
sc.exe start "ServicioRecolectorIT"

# 7. Limpieza
Remove-Item $rutaZipLocal
Write-Host "¡Instalacion completada con exito!" -ForegroundColor Green
