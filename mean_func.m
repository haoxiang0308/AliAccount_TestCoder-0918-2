function avg = calculateMean(inputArray)
%CALCULATMEAN Вычисляет среднее значение массива.
%   AVG = CALCULATMEAN(INPUTARRAY) возвращает среднее значение элементов
%   в векторе INPUTARRAY.

    if isempty(inputArray)
        avg = NaN; % Возвращаем NaN, если массив пуст
        return;
    end
    
    avg = sum(inputArray) / length(inputArray);

end