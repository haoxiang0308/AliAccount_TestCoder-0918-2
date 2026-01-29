-- 递归函数计算列表长度
listLength :: [a] -> Int
listLength [] = 0
listLength (_:xs) = 1 + listLength xs

-- 示例用法
-- listLength [1, 2, 3, 4, 5] -- 返回 5
