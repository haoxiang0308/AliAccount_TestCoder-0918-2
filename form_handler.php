<?php
// Проверяем, была ли форма отправлена методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Получаем данные из формы
    $name = htmlspecialchars($_POST['name']);
    $email = htmlspecialchars($_POST['email']);

    // Создаем строку с данными
    $data = "Имя: " . $name . "\nEmail: " . $email . "\n\n";

    // Генерируем случайное имя файла
    $filename = uniqid('form_data_', true) . '.txt';

    // Пытаемся записать данные в файл
    if (file_put_contents($filename, $data, FILE_APPEND | LOCK_EX)) {
        echo "Данные успешно сохранены в файл: " . $filename;
    } else {
        echo "Ошибка при сохранении данных.";
    }
} else {
    echo "Форма не была отправлена.";
}
?>