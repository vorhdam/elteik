module FPEA_02 where

incInt :: Int -> Int
incInt i = i + 1

incInteger :: Integer -> Integer
incInteger i = i + 1

doubleAdd :: Int -> Int -> Int
doubleAdd n m = 2 * n + m

isZero :: Int -> Bool
isZero 0 = True
isZero n = False

ifZero :: Int -> Int
ifZero 0 = 10
ifZero _ = -10

inc :: Integral a => a -> a -- Hierarchia: Num, Integral, Integer, Int (double check ts)
inc x = x + 1

-- osztani csak double-t és float-ot lehet

divides :: Int -> Int -> Bool
divides n m = isZero (mod m n)

divisors :: Int -> [Int]
divisors n = [x | x <- [1..n], divides x n]

isPrime :: Int -> Bool
isPrime n = divisors n == [1, n]

primesB :: Int -> [Int]
primesB n = [x | x <- [1..n], isPrime x]