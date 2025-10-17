# Функция для решения квадратного уравнения ax² + bx + c = 0
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        sqrt_neg_discriminant = sqrt(-discriminant)
        real_part = -b / (2*a)
        imag_part = sqrt_neg_discriminant / (2*a)
        return (complex(real_part, imag_part), complex(real_part, -imag_part))
    end
end

# Пример использования функции
println("Примеры решения квадратных уравнений:")
println("Корни уравнения x² - 5x + 6 = 0: ", solve_quadratic(1.0, -5.0, 6.0))
println("Корни уравнения x² - 2x + 1 = 0: ", solve_quadratic(1.0, -2.0, 1.0))
println("Корни уравнения x² + 1 = 0: ", solve_quadratic(1.0, 0.0, 1.0))