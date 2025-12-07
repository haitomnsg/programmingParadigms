data Shape
    = Circle Double
    | Square Double        
    | Rectangle Double Double 
    deriving (Show)

area :: Shape -> Double
area (Circle r) = fromIntegral (round (pi * r * r * 100)) / 100
area (Square s) = s * s
area (Rectangle w h) = w * h

main :: IO ()
main = do   
    let shapes = [Circle 12, Square 4, Rectangle 2 5]
    let areas = map area shapes
    print areas