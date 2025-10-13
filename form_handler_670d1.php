<?php
// form_handler.php
// Этот скрипт обрабатывает данные формы и сохраняет их в файл со случайным именем.

// Проверяем, был ли запрос методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы
    $name = $_POST['name'] ?? 'Аноним';
    $email = $_POST['email'] ?? '';
    $message = $_POST['message'] ?? '';

    // Формируем строку данных
    $data = "Имя: $name\nEmail: $email\nСообщение: $message\n------------------------\n";

    // Генерируем случайное имя файла с префиксом
    $random_filename = tempnam('/tmp', 'form_data_');

    // Записываем данные в файл
    if (file_put_contents($random_filename, $data, FILE_APPEND | LOCK_EX)) {
        echo "Данные формы успешно сохранены в файл: " . basename($random_filename);
        // Переименовываем файл в рабочую директорию с расширением .txt
        $new_path = '/workspace/' . basename($random_filename) . '.txt';
        rename($random_filename, $new_path);
        echo " Файл перемещен в: $new_path";
    } else {
        echo "Ошибка при сохранении данных.";
    }
} else {
    // Если не POST, выводим простую HTML-форму для тестирования
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Тестовая форма</title>
    </head>
    <body>
        <h2>Отправьте форму</h2>
        <form method="post" action="">
            <p>
                <label for="name">Имя:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Сообщение:</label><br>
                <textarea id="message" name="message" rows="4" cols="50" required></textarea>
            </p>
            <p>
                <input type="submit" value="Отправить">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>