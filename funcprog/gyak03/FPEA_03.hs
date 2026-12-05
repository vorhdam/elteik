module FPEA_03 where

-- teljes anyag: http://lambda.inf.elte.hu/TypeClasses.xml

-- így lehet más könyvtárakt importálni h később lehessen használni:
-- (itt lehet keresni könyvtárakat: https://hoogle.haskell.org/)
-- import <könyvtár_neve>(<ami_kell_a_könyvtárból>)
-- import Data.Char(chr)

-- típusok között ALAPBÓL átjárás nincs (át kell alakítani először)
-- művelteket csak azonos típusú adatokkal lehet végezni
-- pl. Int + Int, de Num + Int az nem okés
-- ez egy errort fog adni:
-- inc :: Int -> Double -> Int
-- inc n m = n + m

-- Műveletek:
-- Num (Int, Integer, Double): +, -, *
-- Fractional (Double): +, -, *, /
-- Integral (Int, Integer): +, -, *, div, mod

-- Itt Fractional-t használunk, mert abban lehet osztani
average :: Fractional a => a -> a -> a
average n m = (n + m) / 2

-- Átalakítjuk az Integral-okat Fraction-é
average2 :: (Integral a, Fractional b) => [a] -> b
average2 l = fromIntegral (sum l) / fromIntegral (length l)

-- Rekurzió következik (a függvény önmagát hívja meg újból és újból ameddig a végére nem ér.)
fact :: Integer -> Integer
fact 0 = 1
fact x = x * fact (x - 1)