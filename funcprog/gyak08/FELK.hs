module FELK where
import Data.Char(isLower, toUpper)

doubleTriple :: [a] -> [a]
doubleTriple (x:[]) = [x, x, x]
doubleTriple (x:y:[]) = [x, x, y, y]
doubleTriple ls = ls

lengthOfShorter :: [a] -> [b] -> Integer
lengthOfShorter (x:xs) (y:ys) = 1 + (lengthOfShorter xs ys)
lengthOfShorter _ _ = 0

compressLetters :: String -> String
compressLetters (x:y:zs)
    | (x == y) && isLower x = (toUpper x):(compressLetters zs)
    | otherwise = x:(compressLetters (y:zs))
compressLetters ls = ls