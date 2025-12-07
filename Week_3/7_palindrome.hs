isPalindrome :: String -> Bool
isPalindrome [] = True
isPalindrome [_] = True
isPalindrome xs = head xs == last xs && isPalindrome (init (tail xs))

main :: IO ()
main = do
    let testStrings = ["radar", "hello", "level", "world", "madam"]
    let results = map isPalindrome testStrings
    putStrLn $ "Palindrome results: " ++ show results
    putStrLn $ "Is 'radar' a palindrome? " ++ show (isPalindrome "radar")
    putStrLn $ "Is 'hello' a palindrome? " ++ show (isPalindrome "hello")