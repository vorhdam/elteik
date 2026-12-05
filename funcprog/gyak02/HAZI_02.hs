module HAZI_02 where

majorityFunction :: Bool -> Bool -> Bool -> Bool
majorityFunction True x y = x || y
majorityFunction False x y = x && y

replaceMult :: Char -> Char
replaceMult 'x' = '*'
replaceMult x = x