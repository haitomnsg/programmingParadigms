module Main where

import System.IO

-- fibEven computes Fibonacci numbers at even indices
fibEven :: Int -> Int
fibEven 0 = 0
fibEven n = fibOdd (n - 1) + fibEven (n - 1)

-- fibOdd computes Fibonacci numbers at odd indices
fibOdd :: Int -> Int
fibOdd 0 = 1
fibOdd n = fibEven (n - 1) + fibOdd (n - 1)

-- Helper to get the nth Fibonacci number (0-based)
fib :: Int -> Int
fib n
    | n == 0 = 0
    | odd n  = fibOdd (n `div` 2)
    | even n = fibEven (n `div` 2)

main :: IO ()
main = do
        putStrLn "Enter n:"
        input <- getLine
        let n = read input :: Int
            fibSeq = [fib i | i <- [0..n-1]]
        putStrLn $ "Fibonacci sequence up to " ++ show n ++ " terms:"
        print fibSeq