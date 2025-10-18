<?php
// Генерация случайного имени файла
$random_filename = 'form_data_' . bin2hex(random_bytes(8)) . '.txt';

// Проверка, был ли отправлен POST-запрос
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Пример обработки данных формы
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : 'Не указано';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : 'Не указано';
    
    // Формирование строки данных
    $data = "Имя: " . $name . "\nEmail: " . $email . "\n---\n";
    
    // Запись данных в файл
    file_put_contents($random_filename, $data, FILE_APPEND | LOCK_EX);
    
    echo "Данные формы успешно сохранены в файл: " . $random_filename;
} else {
    // Вывод простой формы для тестирования
    echo '
    <html>
    <body>
        <h2>Форма для тестирования</h2>
        <form method="post" action="">
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name"><br><br>
            
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email"><br><br>
            
            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    ';
}
?>