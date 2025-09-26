-- Function to calculate the length of a list recursively
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Example usage
main = do
    print $ listLength [1, 2, 3, 4, 5] -- Should print 5
    print $ listLength []               -- Should print 0
    print $ listLength ['a', 'b', 'c']  -- Should print 3