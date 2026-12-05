module HAZI_06 where

mirrorP :: (Integer, Integer) -> (Integer, Integer) -> (Integer, Integer)
mirrorP (x1, y1) (x2, y2) = ((2 * x1 - x2), (2 * y1 - y2))

range :: [Integer] -> [Integer]
range [] = []
range (x:[]) = [x..]
range (x:y:[]) = [x,y..]
range (x:y:z:xs) = [x,y..z]

dupElems :: [a] -> [a]
dupElems [] = []
dupElems (x:xs) = x:x:dupElems(xs)

elemIds :: Eq a => a -> [a] -> [Int]
elemIds _ [] = []
elemIds s xs = seged 0 s xs
    where
        seged _ _ [] = []
        seged n s (x:xs)
            | x == s = n:seged (n + 1) s xs
            | otherwise = seged (n + 1) s xs