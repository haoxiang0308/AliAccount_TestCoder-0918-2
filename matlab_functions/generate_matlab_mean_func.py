import uuid

# MATLAB функция для вычисления среднего значения
matlab_code = '''function avg = calculate_mean(vec)
    % Вычисляет среднее значение вектора или массива
    if isempty(vec)
        avg = NaN; % или можно вернуть 0, в зависимости от требований
        return;
    end
    avg = sum(vec(:)) / numel(vec);
end
'''

# Генерация случайного имени файла
random_filename = f"/workspace/matlab_functions/calculate_mean_{str(uuid.uuid4())[:8]}.m"

# Запись кода в файл
with open(random_filename, 'w') as f:
    f.write(matlab_code)

print(f"MATLAB функция сохранена в {random_filename}")