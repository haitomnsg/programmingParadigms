calculatePower :: (Num a, Integral b) => a -> b -> a
calculatePower base exponent = base ^ exponent

main :: IO ()
main = do
    let base = 2
    let exponent = 3
    let result = calculatePower base exponent
    putStrLn $ "The result of " ++ show base ++ " raised to the power of " ++ show exponent ++ " is: " ++ show result