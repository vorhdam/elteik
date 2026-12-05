module LAB_09 where

data Shape = Circle (Int, Int) Double | Square (Int, Int) Double | Rectangle (Int, Int) Double Double

shapeArea :: Shape -> Double
shapeArea (Circle coord r) = r^2*pi
shapeArea (Square coord side) = side * side
shapeArea (Rectangle coord sideA sideB) = sideA * sideB

data Answer = No | Maybe | Yes deriving (Show, Eq, Ord)

toString :: Answer -> String
toString No = "No"
toString Maybe = "Maybe"
toString Yes = "Yes"

data Pair = P Int Int

addElems :: Pair -> Int
addElems (P x y) = x + y

data Day = Mon | Tue | Wed | Thu | Fri | Sat | Sun deriving (Show, Eq, Ord, Enum)

isWeekend :: Day -> Bool
isWeekend Sat = True
isWeekend Sun = True
isWeekend _ = False

tomorrow :: Day -> Day
tomorrow Sun = Mon
tomorrow d = succ d

data USTime = AM Int Int | PM Int Int deriving (Eq, Show)

showUSTime :: USTime -> String
showUSTime (AM h m) = show h ++ "." ++ show m ++ " am"
showUSTime (PM h m) = show h ++ "." ++ show m ++ " pm"

workdays :: [Day] -> [Day]
workdays [] = []
workdays (x:xs)
    | isWeekend x = workdays xs
    | otherwise = x:(workdays xs)