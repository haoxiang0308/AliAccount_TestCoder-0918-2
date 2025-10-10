<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Пример обработки данных формы
    $name = htmlspecialchars($_POST['name'] ?? '');
    $email = htmlspecialchars($_POST['email'] ?? '');

    // Простая валидация
    if (!empty($name) && !empty($email)) {
        // Здесь можно добавить логику сохранения в базу данных или отправки по email
        echo "Данные успешно получены!<br>";
        echo "Имя: " . $name . "<br>";
        echo "Email: " . $email . "<br>";
    } else {
        echo "Пожалуйста, заполните все поля.";
    }
} else {
    // Если не POST, выводим форму
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Пример формы</title>
    </head>
    <body>
        <form method="post" action="">
            <label for="name">Имя:</label>
            <input type="text" id="name" name="name" required><br><br>

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required><br><br>

            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    <?php
}
?>