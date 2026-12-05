module BEAD_05 where

signOfHead :: [Integer] -> Integer
signOfHead (x:xs)
   | x > 0 = 1
   | x < 0 = -1
   | otherwise = 0

secondLast :: [a] -> a
secondLast (x:y:z:xs) = secondLast (y:z:xs)
secondLast (x:y:xs) = x

numOfOcc :: Eq a => a -> [a] -> Integer
numOfOcc f [] = 0
numOfOcc f (x:xs)
    | f == x = 1 + numOfOcc f (xs)
    | otherwise = numOfOcc f (xs)