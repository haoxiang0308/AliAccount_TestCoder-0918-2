-- | Function to merge two lists element by element.
-- If one list is shorter, the remaining elements of the longer list are appended.
mergeLists :: [a] -> [a] -> [a]
mergeLists [] ys = ys
mergeLists xs [] = xs
mergeLists (x:xs) (y:ys) = x : y : mergeLists xs ys

-- Example usage:
-- main = print $ mergeLists [1,2,3] [4,5,6,7,8]
-- Output: [1,4,2,5,3,6,7,8]