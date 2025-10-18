// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерация случайного имени файла
    var random_name: [16]u8 = undefined;
    fillRandom(&random_name);
    
    var file_name: [32]u8 = undefined;
    const name_len = std.fmt.bufPrint(&file_name, "point_{}.dat", .{std.fmt.fmtSliceHexLower(&random_name)}) catch {
        return error.FileNameTooLong;
    };
    
    // Открытие файла для записи
    const file = try std.fs.cwd().createFile(file_name[0..name_len], .{});
    defer file.close();
    
    // Запись структуры в файл
    try file.writeStruct(point);
    
    std.debug.print("Point coordinates: x={}, y={} saved to file: {s}\n", .{ point.x, point.y, file_name[0..name_len] });
}

const std = @import("std");
var prng = std.rand.DefaultPrng.init(0);
var rand = prng.random();

fn fillRandom(buffer: []u8) void {
    rand.bytes(buffer);
}