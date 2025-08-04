import Text.Printf (printf)  -- Import printf for formatted output

-- Optimized QuickSort using `filter`
quickSort :: (Ord a) => [a] -> [a]  -- Generic function for sorting any ordered list
quickSort [] = []  -- Base case: An empty list is already sorted
quickSort (x:xs) =  -- Partitioning the list based on the pivot 'x'
    let smaller = quickSort (filter (<= x) xs)  -- Elements less than or equal to 'x'
        larger  = quickSort (filter (> x) xs)   -- Elements greater than 'x'
    in smaller ++ [x] ++ larger  -- Combine sorted parts with the pivot

-- Function to test QuickSort with input lists
testQuickSort :: (Ord a, Show a) => [a] -> IO ()
testQuickSort input = do
    putStrLn "------------------------------------"
    putStrLn "Before Sorting:"
    print input  -- Print the original unsorted list
    putStrLn "After Sorting:"
    print (quickSort input)  -- Print the sorted list

-- Main function to run test cases
main :: IO ()
main = do
    putStrLn "### Integer List Sorting ###"
    testQuickSort ([12, 2, 4, 5, 18] :: [Int])  -- Test with a list of integers
    testQuickSort ([5, 4, 3, 2, 1] :: [Int])  -- Test with a reverse-sorted list
    testQuickSort ([1, 1, 1, 1] :: [Int])  -- Test with identical elements
    testQuickSort ([] :: [Int])  -- Test with an empty list
    testQuickSort ([42] :: [Int])  -- Test with a single element

    putStrLn "\n### String List Sorting ###"
    testQuickSort (["zebra", "apple", "cat", "dog"] :: [String])  -- Test with strings

    putStrLn "\n### Float List Sorting ###"
    testQuickSort ([12.5, 2.3, 4.1, 5.7, 18.2] :: [Double])  -- Test with floating-point numbers
