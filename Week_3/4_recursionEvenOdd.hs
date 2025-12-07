isEven :: Integer -> Bool
isEven 0 = True
isEven n = isOdd (n - 1)

isOdd :: Integer -> Bool
isOdd 0 = False
isOdd n = isEven (n - 1)

main :: IO ()
main = do
    let numbers = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
    let evenNumbers = filter isEven numbers
    let oddNumbers = filter isOdd numbers
    putStrLn $ "Even numbers: " ++ show evenNumbers
    putStrLn $ "Odd numbers: " ++ show oddNumbers