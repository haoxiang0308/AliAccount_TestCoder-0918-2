-- Функция для вычисления площади круга
function calculate_circle_area(radius)
    if radius < 0 then
        print("Радиус не может быть отрицательным!")
        return nil
    end
    local area = math.pi * radius * radius
    return area
end

-- Пример использования
local r = 5
local s = calculate_circle_area(r)
if s then
    print(string.format("Площадь круга с радиусом %.2f равна %.2f", r, s))
end