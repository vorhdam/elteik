module LAB_08 where
import Prelude hiding (zip, concat)

time :: [(Int, Int)]
time = [(h, m) | h <- [0..23], m <- [0..59]]

dominoes :: Integer -> [(Integer, Integer)]
dominoes n = [(a, b) | a <- [0..n], b <- [a..n]]

monotonousSeq :: Int -> [Int]
monotonousSeq n = [x | x <- [1..n], _ <- [1..x]]

zip :: [a] -> [b] -> [(a, b)]
zip (x:xs) (y:ys) = (x, y):(zip xs ys)
zip _ _ = []

indexString :: [Char] -> [(Integer, Char)]
indexString s = zip [1..] s

concat :: [[a]] -> [a]
concat lls = [ e | ls <- lls, e <- ls]

mountain :: Integer -> [Integer]
mountain n = [x | x <- [1..n]] ++ [x | x <- [n-1,n-2..2]]

mountains :: Integer -> [Integer]
mountains n = concat [mountain x | x <- [1..n]]

asteriskSeq :: String
asteriskSeq = unwords [replicate x '*' | x <- [1..]]

numOfAs :: String -> Int
numOfAs s = length [ 1 | 'a' <- s ]

countOfAs :: String -> Int
countOfAs s = length [ 1 | "az" <- words s ]

distantPairs :: [(Integer,Integer)] -> Int
distantPairs ls = length [(x,y) | (x,y) <- ls, abs (x-y) >= 2]
