import Text.Printf (printf)  -- Import printf for formatted output

-- Function to compute the nth Fibonacci number using an iterative helper function
fibonacci :: Integer -> Integer
fibonacci n = fib n  -- Calls the helper function fib
  where
    -- Base cases: Fibonacci(0) = 0, Fibonacci(1) = 1
    fib 0 = 0
    fib 1 = 1
    -- Uses an iterative approach to compute Fibonacci numbers efficiently
    fib n = fibHelper 0 1 n
    
    -- Helper function that iterates to compute Fibonacci numbers
    -- 'a' stores the previous Fibonacci number, 'b' stores the current Fibonacci number
    fibHelper a b 0 = a  -- If count reaches 0, return the current value of 'a'
    fibHelper a b count = fibHelper b (a + b) (count - 1)  -- Shift values and decrement count

-- Main function to run test cases with formatted output
main = do
  putStrLn "Computing Fibonacci numbers:"
  let testCases = [10, 0, 1, 20, 200]  -- List of test cases
  mapM_ (\n -> printf "Fibonacci(%d) = %d\n" n (fibonacci n)) testCases
