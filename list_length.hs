-- | Recursively calculates the length of a list.
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Example usage:
-- main = print (listLength [1, 2, 3, 4, 5]) -- Output: 5