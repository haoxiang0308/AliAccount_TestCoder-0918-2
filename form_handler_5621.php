<?php
// Обработка формы и сохранение данных в файл

// Указываем путь к файлу для сохранения данных
$dataFile = 'form_data.txt';

// Проверяем, была ли форма отправлена методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем и очищаем данные из формы
    $name = isset($_POST['name']) ? trim($_POST['name']) : '';
    $email = isset($_POST['email']) ? trim($_POST['email']) : '';
    $message = isset($_POST['message']) ? trim($_POST['message']) : '';

    // Проверяем, что обязательные поля заполнены (например, email)
    if (!empty($email)) {
        // Форматируем данные для записи
        $entry = date('Y-m-d H:i:s') . " | Name: $name, Email: $email, Message: $message\n";

        // Открываем файл для дозаписи и записываем данные
        if (file_put_contents($dataFile, $entry, FILE_APPEND | LOCK_EX)) {
            echo "Данные успешно сохранены в $dataFile.";
        } else {
            echo "Ошибка при сохранении данных.";
        }
    } else {
        echo "Поле 'Email' обязательно для заполнения.";
    }
} else {
    // Если это не POST-запрос, выводим форму
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Форма обратной связи</title>
    </head>
    <body>
        <h2>Форма обратной связи</h2>
        <form method="post" action="">
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name"><br><br>

            <label for="email">Email (обязательно):</label><br>
            <input type="email" id="email" name="email" required><br><br>

            <label for="message">Сообщение:</label><br>
            <textarea id="message" name="message"></textarea><br><br>

            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    <?php
}
?>