isSpam :: String -> Bool
isSpam mail = any (`elem` words (map toLower mail)) spamKeywords
    where
        spamKeywords = ["free", "win", "money", "offer", "urgent"]
        toLower c = if c >= 'A' && c <= 'Z' then toEnum (fromEnum c + 32) else c

main = do
    let mail = "Congratulations! You have won free money!"
    if isSpam mail
        then putStrLn "Spam"
        else putStrLn "Not Spam"
