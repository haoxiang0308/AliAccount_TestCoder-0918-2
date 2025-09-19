<?php
// Скрипт для обработки данных формы

// Проверяем, что запрос был отправлен методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Получаем данные из формы
    $name = htmlspecialchars(trim($_POST["name"]));
    $email = htmlspecialchars(trim($_POST["email"]));
    $message = htmlspecialchars(trim($_POST["message"]));
    
    // Простая валидация данных
    if (empty($name) || empty($email) || empty($message)) {
        echo "Пожалуйста, заполните все поля формы.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        echo "Пожалуйста, введите корректный email.";
    } else {
        // Здесь можно добавить код для сохранения данных в базу данных
        // или отправки email администратору
        
        // Для демонстрации просто выводим полученные данные
        echo "<h2>Спасибо за ваше сообщение!</h2>";
        echo "<p><strong>Имя:</strong> " . $name . "</p>";
        echo "<p><strong>Email:</strong> " . $email . "</p>";
        echo "<p><strong>Сообщение:</strong> " . $message . "</p>";
    }
} else {
    // Если доступ к скрипту не через POST, выводим сообщение об ошибке
    echo "Доступ к этому скрипту разрешен только через форму.";
}
?>