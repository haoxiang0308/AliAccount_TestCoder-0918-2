# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (или два одинаковых)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни (если a, b, c - действительные числа)
        # Julia автоматически обработает комплексные числа
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Примеры использования
println("Пример 1: x^2 - 5x + 6 = 0 (a=1, b=-5, c=6)")
roots1 = solve_quadratic(1, -5, 6)
println("Корни: ", roots1)

println("\nПример 2: x^2 - 2x + 1 = 0 (a=1, b=-2, c=1)")
roots2 = solve_quadratic(1, -2, 1)
println("Корни: ", roots2)

println("\nПример 3: x^2 + 1 = 0 (a=1, b=0, c=1)")
roots3 = solve_quadratic(1, 0, 1)
println("Корни: ", roots3)
