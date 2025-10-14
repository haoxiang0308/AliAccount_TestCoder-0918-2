function avg = calculate_mean(vec)
    % Вычисляет среднее значение вектора или массива
    if isempty(vec)
        avg = NaN; % или можно вернуть 0, в зависимости от требований
        return;
    end
    avg = sum(vec(:)) / numel(vec);
end
