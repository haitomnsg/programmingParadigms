squareNumber :: Int -> Int
squareNumber x = x * x

main :: IO ()
main = do
  let result = squareNumber 5
  putStrLn ("Square is " ++ show result)