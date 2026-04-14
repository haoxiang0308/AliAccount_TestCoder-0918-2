# Generar nombre aleatorio para el archivo
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})

# Crear nombre del archivo
$outputFile = "services_$randomName.txt"

# Listar servicios en ejecución y guardarlos en el archivo
Get-Service | Where-Object { $_.Status -eq 'Running' } | Out-File -FilePath $outputFile

# Mostrar mensaje de confirmación
Write-Output "Archivo creado: $outputFile"
Write-Output "Servicios en ejecución guardados: $((Get-Service | Where-Object { $_.Status -eq 'Running' }).Count)"
