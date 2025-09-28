<?php
// Простой обработчик формы
// Определяем целевой файл для сохранения
\$dataFile = 'form_data.txt';

// Проверяем, была ли форма отправлена методом POST
if (\$_SERVER['REQUEST_METHOD'] === 'POST') {
    // Собираем данные из формы
    \$name = \$_POST['name'] ?? 'Не указано';
    \$email = \$_POST['email'] ?? 'Не указано';
    \$message = \$_POST['message'] ?? 'Не указано';

    // Форматируем данные для записи
    \$entry = date('Y-m-d H:i:s') . " - Имя: \$name, Email: \$email, Сообщение: \$message\\n";

    // Пытаемся записать данные в файл
    if (file_put_contents(\$dataFile, \$entry, FILE_APPEND | LOCK_EX)) {
        echo "Спасибо! Ваши данные сохранены.";
    } else {
        echo "Ошибка: Не удалось сохранить данные.";
    }
} else {
    // Если это не POST-запрос, отображаем форму
    echo '
    <html>
    <head><title>Форма обратной связи</title></head>
    <body>
        <h2>Форма обратной связи</h2>
        <form method="post" action="">
            <p><label>Ваше имя: <input type="text" name="name" required></label></p>
            <p><label>Ваш email: <input type="email" name="email" required></label></p>
            <p><label>Сообщение: <textarea name="message" required></textarea></label></p>
            <p><input type="submit" value="Отправить"></p>
        </form>
    </body>
    </html>
    ';
}
?>