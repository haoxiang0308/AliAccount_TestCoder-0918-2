-- Функция для объединения двух списков
myConcat :: [a] -> [a] -> [a]
myConcat [] ys = ys
myConcat (x:xs) ys = x : myConcat xs ys

-- Пример использования
main :: IO ()
main = do
    let list1 = [1, 2, 3]
        list2 = [4, 5, 6]
        result = myConcat list1 list2
    putStrLn $ "Результат объединения " ++ show list1 ++ " и " ++ show list2 ++ ": " ++ show result
