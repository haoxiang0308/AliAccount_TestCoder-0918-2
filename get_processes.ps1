# Генерация случайного имени файла
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"

# Получение списка процессов и сохранение в файл со случайным именем
Get-Process | Out-File -FilePath $randomFileName

Write-Output "Список процессов сохранен в файл: $randomFileName"