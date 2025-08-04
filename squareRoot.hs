import Text.Printf (printf)  -- Import printf for formatted output
import Data.List (isInfixOf)

-- Function to compute square root using Binary Search
squareRoot :: Double -> Double
squareRoot n
  | n < 0     = 0 / 0  -- Return NaN (0/0) for negative inputs
  | n == 0    = 0  -- Square root of 0 is 0
  | otherwise = binarySearch 0 (max 1 n) (1e-5)  -- Adjusted range for numbers < 1
  where
    -- Binary search helper function
    binarySearch low high accuracy
      | high - low < accuracy = mid  -- Stop when precision is achieved
      | mid * mid > n         = binarySearch low mid accuracy  -- Search in the lower half
      | otherwise             = binarySearch mid high accuracy  -- Search in the upper half
      where 
        mid = (low + high) / 2  -- Compute the midpoint

-- Main function to run test cases with formatted output
main :: IO ()
main = do
  putStrLn "Testing squareRoot function with improved precision (5 decimal places):"
  -- Loop through test values and print the computed square roots
  mapM_ (\x -> let result = squareRoot x
                   output = if show result == "NaN" then "Error: Negative Input" else printf "%.5f" result
               in printf "squareRoot(%.5f) = %s\n" x output) 
    [23.56, 16.0, 2.0, 100.0, 0.25, 0.01, 50.0, 1.0, 225.0, -4.0, 0]
