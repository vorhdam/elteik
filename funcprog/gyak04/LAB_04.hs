module LAB_04 where
import Data.Char(toUpper, toLower)

powerN :: Integer -> Integer -> Integer
powerN x 0 = 1
powerN x y = x * powerN x (y - 1)

sphereVolume :: Double -> Double
sphereVolume r = (4 * r ^ 3 * pi) / 3

min :: Ord a => a -> a -> a
min x y
    | x <= y  =  x
    | otherwise  =  y

myAbs :: Integer -> Integer
myAbs x
    | x < 0 = (-1) * x
    | otherwise = x

sign :: Integer -> Integer
sign x
    | x < 0 = -1
    | x > 0 = 1
    | otherwise = 0

swapUpperLower :: Char -> Char
swapUpperLower c
    | c == toUpper(c) = toLower(c)
    | otherwise = toUpper(c)

fact :: Integer -> Integer
fact 0 = 1
fact n
    | n >= 0 = n * fact(n-1)

sumTo :: Integer -> Integer
sumTo 1 = 1
sumTo n
    | n > 0 = n + sumTo(n-1)
    | otherwise = 0

sumBetween :: Integer -> Integer -> Integer
sumBetween n m
    | n == m = m
    | n > m = n + sumBetween (n-1) m
    | n < m = n + sumBetween (n+1) m

sumSquaresFromTo :: Integer -> Integer -> Integer
sumSquaresFromTo n m
    | n > m = 0
    | otherwise = n ^ 2 + sumSquaresFromTo (n+1) m

sqr :: Integer -> Integer
sqr n = n ^ 2

pwr :: Integer -> Integer -> Integer
pwr x n
    | n == 0 = 1
    | n `mod` 2 == 1 = x * x ^ (n-1)
    | otherwise = sqr (x ^ (n `div` 2))