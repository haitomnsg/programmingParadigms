factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

main :: IO ()
main = do
    let n = 5
    let result = factorial n
    putStrLn $ "The factorial of " ++ show n ++ " is: " ++ show result