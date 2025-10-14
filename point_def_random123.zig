// Определение структуры Point
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования
pub fn main() void {
    const p = Point{ .x = 3.14, .y = 2.71 };
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ p.x, p.y });
}

const std = @import("std");