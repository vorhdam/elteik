module HAZI_11 where
import Data.Char (isUpper)

repeatUntil :: (a -> Bool) -> (a -> a) -> a -> a
repeatUntil p f x
    | p x       = x
    | otherwise = repeatUntil p f (f x)

monogram :: String -> String
monogram s = concat (map (\w -> [head w, '.']) (filter (\w -> not (null w) && isUpper (head w)) (words s)))

strictlyIncreasing :: Ord a => [a] -> Bool
strictlyIncreasing xs = null xs || all (\b -> b) (zipWith (<) xs (tail xs))

collatzSteps :: Integer -> Int
collatzSteps n = length (takeWhile (/= 1) (iterate collatzStep n))
  where
    collatzStep x
        | even x    = x `div` 2
        | otherwise = 3 * x + 1