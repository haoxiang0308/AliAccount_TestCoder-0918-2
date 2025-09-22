<?php
// Скрипт для обработки данных формы
// Генерируем случайное имя для лога (имитация уникальности)
$logFileName = 'form_log_' . uniqid() . '.txt';
$logFile = fopen($logFileName, 'a') or die('Невозможно открыть файл лога!');

// Проверяем, была ли отправлена форма методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Получаем данные из формы
    $name = htmlspecialchars(trim($_POST['name'] ?? ''));
    $email = htmlspecialchars(trim($_POST['email'] ?? ''));
    $message = htmlspecialchars(trim($_POST['message'] ?? ''));

    // Простая валидация
    if (empty($name) || empty($email) || empty($message)) {
        $error_msg = "Ошибка: Все поля обязательны для заполнения.\n";
        echo $error_msg;
        fwrite($logFile, date('Y-m-d H:i:s') . " - " . $error_msg);
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error_msg = "Ошибка: Неверный формат email.\n";
        echo $error_msg;
        fwrite($logFile, date('Y-m-d H:i:s') . " - " . $error_msg);
    } else {
        // Обработка данных (в данном случае - запись в лог)
        $success_msg = "Форма успешно отправлена!\nИмя: $name\nEmail: $email\nСообщение: $message\n";
        echo nl2br($success_msg);
        fwrite($logFile, date('Y-m-d H:i:s') . " - " . str_replace("\n", " | ", $success_msg) . "\n");

        // Здесь можно добавить отправку email, сохранение в БД и т.д.
    }
} else {
    echo "Неверный метод запроса.";
    fwrite($logFile, date('Y-m-d H:i:s') . " - Неверный метод запроса.\n");
}

fclose($logFile);
?>
