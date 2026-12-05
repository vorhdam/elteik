module LAB_10 where

data MaybeInt = NotInt | JustInt Int deriving (Show)

safeIntDiv :: Int -> Int -> MaybeInt
safeIntDiv n 0 = NotInt
safeIntDiv n m = JustInt (n `div` m)

data MaybeInteger = NotInteger | JustInteger Integer deriving (Show)

safeIntegerDiv :: Integer -> Integer -> MaybeInteger
safeIntegerDiv n 0 = NotInteger
safeIntegerDiv n m = JustInteger (n `div` m)

safeDiv :: Integral a => a -> a -> Maybe a
safeDiv n 0 = Nothing
safeDiv n m = Just (n `div` m)

safeHead :: [a] -> Maybe a
safeHead (x:xs) = Just x
safeHead []     = Nothing

safeTail :: [a] -> Maybe [a]
safeTail (x:xs) = Just xs
safeTail []     = Nothing

maybeAdd :: Num a => Maybe a -> Maybe a -> Maybe a
maybeAdd (Just a) (Just b) = Just (a + b)
maybeAdd (Just a) _ = Just a
maybeAdd _ (Just b) = Just b
maybeAdd _ _ = Nothing

elemIndex :: Eq a => a -> [a] -> Maybe Int
elemIndex s ls = elemIndexSeged s ls 0
    where 
        elemIndexSeged _ [] _ = Nothing
        elemIndexSeged s (x:xs) acc
            | s == x = Just acc
            | otherwise = elemIndexSeged s xs (acc+1)

maybeSum :: Num a => [Maybe a] -> a
maybeSum [] = 0
maybeSum ((Just x):xs) = x + maybeSum xs
maybeSum (_:xs) = maybeSum xs