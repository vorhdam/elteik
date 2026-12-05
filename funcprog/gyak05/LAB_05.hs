module LAB_05 where
import Data.Char(toUpper)
import GHC.Internal.Num (integerIsNegative)

isEmpty :: [a] -> Bool
isEmpty [] = True
isEmpty _  = False

isSingleton :: [a] -> Bool
isSingleton (x:[]) = True
isSingleton _ = False

isDoubleton :: [a] -> Bool
isDoubleton (x:y:[]) = True
isDoubleton _ = False

hd :: [a] -> a
hd (x:xs) = x

tl :: [a] -> a
tl (x:[]) = x
tl (x:xs) = tl xs

toUpperFirst :: String -> String
toUpperFirst (x:xs) = toUpper x : xs
toUpperFirst x = x

myLength :: [a] -> Int
myLength [] = 0
myLength (x:xs) = 1 + myLength xs

mySum :: Num a => [a] -> a
mySum [] = 0
mySum (x:xs) = x + mySum xs

myProduct :: Num a => [a] -> a
myProduct [] = 1
myProduct (x:xs) = x * myProduct xs

myLast :: [a] -> a
myLast (x:[]) = x
myLast (x:xs) = myLast xs

myMinimum :: [Integer] -> Integer
myMinimum (x:[]) = x
myMinimum (x:y:xs) 
    | x > y = myMinimum (y:xs)
    | otherwise = myMinimum(x:xs)

infixl 9 !:!
(!:!) :: [a] -> Int -> a
(!:!) (x:xs) 0 = x
(!:!) (x:xs) i = (!:!) xs (i-1)

myDrop :: Int -> [a] -> [a]
myDrop _ [] = []
myDrop i (x:xs)
    | i < 1 = x:xs
    | otherwise = myDrop (i-1) (xs)

myElem :: Eq a => a -> [a] -> Bool
myElem f [] = False
myElem f (x:xs)
    | f == x = True
    | otherwise = myElem f xs

isAscending :: Ord a => [a] -> Bool
isAscending [] = True
isAscending (x:[]) = True
isAscending (x:y:xs)
    | x < y = isAscending (y:xs)
    | otherwise = False