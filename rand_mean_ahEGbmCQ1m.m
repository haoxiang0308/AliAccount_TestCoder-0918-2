function result = mean_func(data)
% MEAN_FUNC Вычисляет среднее значение массива данных
% Вход:
%   data - вектор или матрица числовых значений
% Выход:
%   result - среднее значение элементов

    result = mean(data(:));
end