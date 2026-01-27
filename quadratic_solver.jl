# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Проверка на корректность коэффициента a
    if a == 0
        error("Коэффициент 'a' не может быть равен нулю для квадратного уравнения")
    end
    
    # Вычисление дискриминанта
    D = b^2 - 4*a*c
    
    # Определение количества корней и их значений
    if D > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(D)) / (2*a)
        x2 = (-b - sqrt(D)) / (2*a)
        return (x1, x2)
    elseif D == 0
        # Один действительный корень (кратный)
        x = -b / (2*a)
        return (x,)
    else
        # Два комплексных корня
        real_part = -b / (2*a)
        imag_part = sqrt(-D) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Примеры использования
println("Пример 1: Решение x^2 - 5x + 6 = 0")
result1 = solve_quadratic(1, -5, 6)
println("Корни: ", result1)

println("\nПример 2: Решение x^2 + 2x + 1 = 0")
result2 = solve_quadratic(1, 2, 1)
println("Корень: ", result2)

println("\nПример 3: Решение x^2 + x + 1 = 0")
result3 = solve_quadratic(1, 1, 1)
println("Комплексные корни: ", result3)
