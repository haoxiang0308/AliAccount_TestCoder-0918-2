"""
Функция для решения квадратного уравнения ax^2 + bx + c = 0.
Возвращает кортеж (x1, x2), где x1 и x2 - корни уравнения.
Если корней нет, возвращает (nothing, nothing).
Если a = 0, возвращает (x, nothing), где x - корень линейного уравнения bx + c = 0.
"""
function solve_quadratic(a, b, c)
    if a == 0
        # Линейное уравнение bx + c = 0
        if b == 0
            # Нет решения или бесконечно много решений
            return (nothing, nothing)
        else
            x = -c / b
            return (x, nothing)
        end
    end

    discriminant = b^2 - 4*a*c
    if discriminant < 0
        return (nothing, nothing)
    elseif discriminant == 0
        x = -b / (2*a)
        return (x, x)
    else
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Примеры использования:
println("Корни уравнения x^2 - 5x + 6 = 0: ", solve_quadratic(1, -5, 6))
println("Корни уравнения x^2 - 2x + 1 = 0: ", solve_quadratic(1, -2, 1))
println("Корни уравнения x^2 + 1 = 0: ", solve_quadratic(1, 0, 1))
println("Корни уравнения 0x^2 + 2x - 4 = 0: ", solve_quadratic(0, 2, -4))