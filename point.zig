// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() void {
    // Пример создания экземпляра структуры Point
    const myPoint = Point{ .x = 3.5, .y = 7.2 };
    
    // Вывод информации о точке (для демонстрации)
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ myPoint.x, myPoint.y });
}

const std = @import("std");