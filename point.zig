const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    name: []const u8 = "unnamed",
};

pub fn main() !void {
    // Создаем экземпляр структуры Point
    const myPoint = Point{
        .x = 3.14,
        .y = 2.71,
        .name = "origin",
    };

    // Выводим информацию о точке
    std.debug.print("Point {s}: x = {}, y = {}\n", .{ myPoint.name, myPoint.x, myPoint.y });

    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.getrandom(std.mem.asBytes(&seed));
        break :blk seed;
    });
    const rand = prng.random();

    var file_name_buffer: [20]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "point_{}.dat", .{rand.int(u32)});

    // Сохраняем информацию о точке в файл
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();

    try file.writeAll(std.mem.asBytes(&myPoint));
    std.debug.print("Point data saved to {s}\n", .{file_name});
}