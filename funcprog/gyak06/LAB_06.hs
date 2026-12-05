module LAB_06 where
import Data.Char(isUpper)

myTake :: Int -> [a] -> [a]
myTake _ [] = []
myTake n (x:xs)
    | n <= 0 = []
    | otherwise = x:(myTake (n-1) xs)

myReplicate :: Int -> a -> [a]
myReplicate n m
    | n <= 0 = []
    | otherwise = m:(myReplicate (n-1) m)

myRepeat :: a -> [a]
myRepeat n = n : (myRepeat n)

onlyUppers :: String -> String
onlyUppers [] = []
onlyUppers (x:xs)
    | isUpper(x) = x:onlyUppers(xs)
    | otherwise = onlyUppers(xs)

infixr 5 +:+
(+:+) :: [a] -> [a] -> [a]
(+:+) [] y = y
(+:+) (x:xs) y = x:((+:+) xs y)

sortedMerge :: Ord a => [a] -> [a] -> [a]
sortedMerge [] y = y
sortedMerge x [] = x
sortedMerge (x:xs) (y:ys)
    | x < y = x:(sortedMerge xs (y:ys))
    | otherwise = y:(sortedMerge (x:xs) ys)

descending :: Integer -> [Integer]
descending x = [x,(x-1)..(-x)]

divByN :: Integer -> [Integer]
divByN n
    | n <= 0 = []
    | otherwise = [0,n..]

ithInSeq :: Integer -> Integer -> Int -> Integer
ithInSeq x y i = [x,y..] !! (i-1)

nthLetter :: Int -> Bool -> Char
nthLetter i True = ['A'..'Z'] !! i
nthLetter i False = ['a'..'z'] !! i