# Получить список всех процессов
$processes = Get-Process

# Сгенерировать случайное имя файла с расширением .csv
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".csv"

# Сохранить список процессов в CSV-файл со случайным именем
$processes | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $randomFileName"