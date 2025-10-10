#!/bin/bash

# Создаем PowerShell скрипт
cat << 'EOF' > /workspace/get_processes.ps1
# Получаем список процессов
$processes = Get-Process

# Генерируем случайное имя файла
$randomFileName = "ProcessList_" + (Get-Random -Maximum 99999) + ".txt"

# Сохраняем список процессов в файл
$processes | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Список процессов сохранен в файл: $randomFileName"
EOF

# Делаем bash-скрипт исполняемым (опционально для внутреннего использования, но хорошая практика)
chmod +x /workspace/create_ps_script.sh

# Выполняем созданный PowerShell скрипт
pwsh -File /workspace/get_processes.ps1