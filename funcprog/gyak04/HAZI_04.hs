module HAZI_04 where

coneSurface :: Double -> Double -> Double
coneSurface r h = pi * r * (r + sqrt(h^2 + r^2))

discount :: Double -> Double
discount y
    | y <= 50000 = y
    | y <= 100000 = y * 0.95
    | y <= 500000 = y * 0.90
    | otherwise = y * 0.85

geomTerm :: Double -> Double -> Int -> Double
geomTerm a q n
    | n <= 1    = a
    | otherwise = geomTerm a q (n - 1) * q

divides :: Integer -> Integer -> Bool
divides a b = a `mod` b == 0

sumOfDivisors :: Integer -> Integer
sumOfDivisors n
    | n <= 0    = 0
    | otherwise = sum [i | i <- [1..n], divides n i]