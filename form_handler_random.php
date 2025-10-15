<?php
// Обработка данных формы после отправки методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Проверка и фильтрация данных
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = filter_var($_POST['email'], FILTER_SANITIZE_EMAIL);
    $message = htmlspecialchars($_POST['message'] ?? '');

    // Простая проверка на заполненность обязательных полей
    if (!empty($name) && !empty($email)) {
        // Валидация email
        if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
            // Здесь можно добавить код для отправки email или сохранения в базу данных
            // Например: $result = saveToDatabase($name, $email, $message);

            // Вывод подтверждающего сообщения
            echo "<h2>Спасибо, \$name!</h2>";
            echo "<p>Ваше сообщение: <br> \$message </p>";
        } else {
            echo "<p style='color:red;'>Неверный формат email.</p>";
        }
    } else {
        echo "<p style='color:red;'>Пожалуйста, заполните обязательные поля (Имя и Email).</p>";
    }
} else {
    // Если форма не была отправлена, вывести сообщение
    echo "<p>Данные не отправлены. Пожалуйста, используйте форму.</p>";
}
?>