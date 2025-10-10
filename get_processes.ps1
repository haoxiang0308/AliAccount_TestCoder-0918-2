# Получаем список процессов
$processes = Get-Process

# Генерируем случайное имя файла
$randomFileName = "ProcessList_" + (Get-Random -Maximum 99999) + ".txt"

# Сохраняем список процессов в файл
$processes | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Список процессов сохранен в файл: $randomFileName"
