function avg = my_mean(vec)
%MY_MEAN Вычисляет среднее значение вектора.
%   AVG = MY_MEAN(VEC) возвращает среднее значение элементов в векторе VEC.

    if isempty(vec)
        error('Input vector is empty.');
    end

    avg = sum(vec) / length(vec);
end