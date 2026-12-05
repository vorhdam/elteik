module HAZI_08 where

wave :: Integer -> [Integer]
wave n = [x | x <- [0, 1 .. n]] ++ [x | x <- [n - 1, n - 2 .. (-n + 1)]] ++ [x | x <- [(-n), (-n + 1) .. (-1)]]

waves :: Integer -> [Integer]
waves n = concat [wave x | x <- [1 .. n]]

chessboardFields :: [(Int, Char)]
chessboardFields = [(a, b) | a <- [1 .. 8], b <- ['a' .. 'h']]

rookMoves :: (Int, Char) -> [(Int, Char)]
rookMoves (r, c) =
  [(a, b) | a <- [1 .. 8], b <- ['a' .. 'h'], a == r || b == c, (a, b) /= (r, c)]

bishopMoves :: (Int, Char) -> [(Int, Char)]
bishopMoves (r, c) =
  [(a, b) | a <- [1 .. 8], b <- ['a' .. 'h'], abs (a - r) == abs (fromEnum b - fromEnum c), (a, b) /= (r, c)]
