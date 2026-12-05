module HAZI_03 where

indexOfArg :: Integer -> Integer -> Integer -> Integer
indexOfArg 0 _ _ = 1
indexOfArg _ 0 _ = 2
indexOfArg _ _ 0 = 3
indexOfArg _ _ _ = -1

doOverlap :: Int -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Bool
doOverlap x1 y1 x2 y2 x3 y3 x4 y4 = 
    not((x2 < x3) || (x4 < x1) || (y2 < y3) || (y4 < y1))

doubleFact :: Integer -> Integer
doubleFact 0 = 1
doubleFact 1 = 1
doubleFact n = n * doubleFact (n - 2)

lnko :: Integer -> Integer -> Integer
lnko a 0 = a
lnko a b = lnko b (a `mod` b)

lkkt :: Integer -> Integer -> Integer
lkkt a b = (a * b) `div` (lnko a b)

sumOfDigits :: Integer -> Integer
sumOfDigits 0 = 0
sumOfDigits i = i `mod` 10 + sumOfDigits(i `div` 10)