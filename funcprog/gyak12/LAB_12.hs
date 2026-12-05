module LAB_12 where
import Data.List (group, sort)
import Data.Char (isSpace)

compress :: Eq a => [a] -> [(a, Int)]
compress ls = map (\l -> (head l, length l)) (group ls)

notNull :: [a] -> Bool
notNull = not . null

myEven :: Integral a => a -> Bool
myEven = (==0) . (`mod` 2)

numbersMadeOfOnes :: [Integer]
numbersMadeOfOnes = iterate ((+1) . (*10)) 1

numbersMadeOfThrees :: [Integer]
numbersMadeOfThrees = iterate ((+3) . (*10)) 3

dropSpaces :: String -> String
dropSpaces = dropWhile isSpace

trim :: String -> String
trim = reverse . dropSpaces . reverse . dropSpaces

mapMap :: (a -> b) -> [[a]] -> [[b]]
mapMap = map . map

firstLetters :: String -> String
firstLetters = (unwords . map (take 1) . words)

monogram :: String -> String
monogram = (unwords . map ((:".") . head ) . words)

myUntil :: (a -> Bool) -> (a -> a) -> a -> a
myUntil pred f = head . (dropWhile (not . pred)) . (iterate f)

uniq :: Ord a => [a] -> [a]
uniq = map head . group . sort

repeated :: Ord a => [a]{-véges-} -> [a]
repeated = map head . filter ((>1) . length) . group . sort

mapFiltered :: (a -> Bool) -> (a -> b) -> [a] -> [b]
mapFiltered pred f = map f . filter pred

filterMapped :: (b -> Bool) -> (a -> b) -> [a] -> [b]
filterMapped pred f = filter pred . map f
