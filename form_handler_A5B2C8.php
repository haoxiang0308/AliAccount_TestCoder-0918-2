<?php
// Проверяем, был ли запрос отправлен методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Пример обработки данных из формы
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');

    // Простая валидация (может быть расширена)
    if (!empty($name) && !empty($email)) {
        // Здесь можно добавить логику для сохранения в базу данных или файл
        $data = "Имя: $name, Email: $email\n";
        file_put_contents('form_data.txt', $data, FILE_APPEND | LOCK_EX);

        echo "Данные успешно сохранены!";
    } else {
        echo "Пожалуйста, заполните все поля.";
    }
} else {
    // Если запрос не POST, возможно, это попытка прямого доступа
    echo "Метод запроса не поддерживается.";
}
?>