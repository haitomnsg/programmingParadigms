calculatePower :: Integer -> Integer -> Integer
calculatePower base exp = base ^ exp

factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

applyFunction :: (a -> b) -> [a] -> [b]
applyFunction = map

-- A custom function of your choice (e.g., double each number)
customFunction :: Integer -> Integer
customFunction x = x * 2

main :: IO ()
main = do
    -- Power calculation
    putStrLn "Enter a base:"
    baseStr <- getLine
    putStrLn "Enter an exponent:"
    expStr <- getLine
    let base = read baseStr :: Integer
        exponent = read expStr :: Integer
        powerResult = calculatePower base exponent
    putStrLn $ "Result: " ++ show base ++ " ^ " ++ show exponent ++ " = " ++ show powerResult

    -- Factorial calculation
    putStrLn "\nEnter a non-negative integer to calculate its factorial:"
    factStr <- getLine
    let n = read factStr :: Integer
        factResult = factorial n
    putStrLn $ "Factorial of " ++ show n ++ " is " ++ show factResult

    -- Applying a function to a list
    putStrLn "\nEnter a list of integers (space-separated):"
    listStr <- getLine
    let numbers = map read (words listStr) :: [Integer]
        incrementedNumbers = applyFunction (+1) numbers
        doubledNumbers = applyFunction customFunction numbers
        putStrLn $ "Incremented numbers: " ++ show incrementedNumbers
        putStrLn $ "Doubled numbers: " ++ show doubledNumbers
        -- Even and odd numbers
    let evenNumbers = filter even numbers
        oddNumbers = filter odd numbers
        putStrLn $ "Even numbers: " ++ show evenNumbers
        putStrLn $ "Odd numbers: " ++ show oddNumbers
        putStrLn "\nAll operations completed successfully!"