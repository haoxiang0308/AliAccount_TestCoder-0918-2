// Имитация структуры данных точки в Zig
// Так как компилятор Zig не установлен, это просто текстовый файл с синтаксисом Zig

const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования
const my_point = Point{ .x = 3.14, .y = 2.71 };

// Вывод в stdout (требует компилятор Zig для выполнения)
// std.debug.print("Point: {{ x: {d}, y: {d} }}\n", .{ my_point.x, my_point.y });