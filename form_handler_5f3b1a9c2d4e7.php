<?php
// Обработка формы и сохранение данных в файл

// Проверяем, был ли запрос методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $name = $_POST['name'] ?? '';
    $email = $_POST['email'] ?? '';

    // Простая валидация (можно расширить)
    if (!empty($name) && !empty($email)) {
        // Подготавливаем строку для записи
        $data = "Имя: " . $name . ", Email: " . $email . " - " . date('Y-m-d H:i:s') . "\n";

        // Генерируем случайное имя файла
        $fileName = 'form_data_' . uniqid() . '.txt';

        // Пытаемся записать данные в файл
        if (file_put_contents($fileName, $data, FILE_APPEND | LOCK_EX)) {
            echo "Данные успешно сохранены в файл: " . $fileName;
        } else {
            echo "Ошибка при сохранении данных.";
        }
    } else {
        echo "Пожалуйста, заполните все поля формы.";
    }
} else {
    echo "Доступ запрещен.";
}
?>