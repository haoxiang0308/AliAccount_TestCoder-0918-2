// Определяем структуру Point для хранения координат x и y
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    // Создаем экземпляр структуры Point
    const my_point = Point{ .x = 3.14, .y = 2.71 };

    // Печатаем значения полей структуры (опционально)
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ my_point.x, my_point.y });
}

const std = @import("std");