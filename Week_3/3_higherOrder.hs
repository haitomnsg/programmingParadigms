applyFunction :: (Int -> Int) -> [Int] -> [Int]
applyFunction f lst = map f lst

main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    let incrementedNumbers = applyFunction (+1) numbers
    print incrementedNumbers