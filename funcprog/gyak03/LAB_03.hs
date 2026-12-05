module LAB_03 where

secondsInLeapYear :: Integer
secondsInLeapYear = 366 * 24 * 60 * 60

double :: Integer -> Integer
double i = i * 2

isEven :: Integer -> Bool
isEven i = i `mod` 2 == 0

isOdd :: Integer -> Bool
isOdd i = not(isEven(i))

divides :: Integer -> Integer -> Bool
divides x y = y `mod` x == 0

triangleSides :: Integer -> Integer -> Integer -> Bool
triangleSides a b c = (a + b) > c && (b + c) > a && (a + c) > b

isLeapYear :: Integer -> Bool
isLeapYear y = (y `divides` 400)
    || ((y `divides` 4) && not(y `divides` 100))

isZero :: Integer -> Bool
isZero 0 = True
isZero _ = False

mul3 :: Int -> Int -> Int
mul3 x y = (x * y) `mod` 3

nextDay :: Int -> Int
nextDay 6 = 0
nextDay i = i + 1

sumTo :: Integer -> Integer
sumTo 0 = 0
sumTo i = i + sumTo(i - 1)

multiply :: Integer -> Integer -> Integer
multiply 0 y = 0
multiply 1 y = y
multiply x y = y + multiply (x - 1) y

sumSquaresTo :: Integer -> Integer
sumSquaresTo 1 = 1
sumSquaresTo i = i * i + sumSquaresTo(i - 1)

powerN :: Integer -> Integer -> Integer
powerN x 0 = 1
powerN x y = x * powerN x (y - 1)

fibonacci :: Integer -> Integer
fibonacci 0 = 0
fibonacci 1 = 1
fibonacci i = fibonacci (i-1) + fibonacci (i-2)

tribonacci :: Integer -> Integer
tribonacci 0 = 0
tribonacci 1 = 0
tribonacci 2 = 1
tribonacci i = tribonacci (i-1) + tribonacci (i-2) + tribonacci (i-3)

sumOfDigits :: Integer -> Integer
sumOfDigits 0 = 0
sumOfDigits i = i `mod` 10 + sumOfDigits(i `div` 10)