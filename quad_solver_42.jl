"""
Функция для решения квадратного уравнения ax^2 + bx + c = 0.

# Аргументы
- `a`: коэффициент при x^2
- `b`: коэффициент при x
- `c`: свободный член

# Возвращает
- Кортеж из двух корней (x1, x2), которые могут быть вещественными или комплексными числами.
"""
function solve_quadratic(a, b, c)
    discriminant = b^2 - 4*a*c
    sqrt_discriminant = sqrt(complex(discriminant))
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    return (x1, x2)
end

# Примеры использования:
println("Пример 1: x^2 - 5x + 6 = 0 (a=1, b=-5, c=6)")
roots1 = solve_quadratic(1, -5, 6)
println("Корни: ", roots1)

println("\nПример 2: x^2 + 2x + 5 = 0 (a=1, b=2, c=5) - комплексные корни")
roots2 = solve_quadratic(1, 2, 5)
println("Корни: ", roots2)

println("\nПример 3: x^2 - 4x + 4 = 0 (a=1, b=-4, c=4) - один корень (дискриминант = 0)")
roots3 = solve_quadratic(1, -4, 4)
println("Корни: ", roots3)