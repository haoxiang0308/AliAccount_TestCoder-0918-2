const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: ?f32 = null, // z-координата может быть опциональной
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{
        .x = 3.5,
        .y = 7.2,
        .z = 2.1,
    };
    
    // Открываем файл для записи со случайным именем
    const random_name = "point_data_" ++ randomString(8) ++ ".txt";
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates:\nx: {d}\ny: {d}\nz: {?d}\n", .{ point.x, point.y, point.z });
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайной строки
fn randomString(comptime length: usize) [length + 1:0]u8 {
    var result: [length + 1:0]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    // Используем простой счетчик в качестве "случайного" источника
    var i: usize = 0;
    while (i < length) : (i += 1) {
        // В реальном приложении использовался бы криптографически безопасный генератор
        // Здесь просто используем текущее время в качестве "случайного" индекса
        const index = @as(usize, @truncate(@as(u64, @bitCast(@as(i32, @intCast(std.time.milliTimestamp())))) % chars.len));
        result[i] = chars[index];
    }
    result[length] = 0;
    return result;
}