# Генерируем случайное имя файла
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"

# Команда PowerShell для получения списка процессов и сохранения в файл
Get-Process | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Список процессов сохранен в файл: $randomFileName"