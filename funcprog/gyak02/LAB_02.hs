module LAB_02 where
import Prelude hiding ((||), (&&), not)

inc :: Int -> Int
inc n = n + 1

multAdd :: Int -> Int -> Int
multAdd n m = n * m + n + m

not :: Bool -> Bool -- saját not függvény
not True = False
not _ = True

(&&) :: Bool -> Bool -> Bool -- saját és függvény
(&&) True   x  = x
(&&) _      _  = False

(||) :: Bool -> Bool -> Bool -- saját vagy függvény
(||) True  _ = True
(||) _     x = x

xor :: Bool -> Bool -> Bool -- saját xor függvény
xor x y = not x == y


(-->) :: Bool -> Bool -> Bool -- saját implikáció függvény
(-->) True  x = x
(-->) False _ = True

isA :: Char -> Bool -- isA függvény
isA 'A' = True
isA 'a' = True
isA _   = False

replaceNewLine :: Char -> Char -- replaceNewLine függvény
replaceNewLine '\n' = ' '
replaceNewLine x   = x

isNewLine :: Char -> Bool -- isNewLine függvény
isNewLine '\n' = True
isNewLine _    = False

isVowel :: Char -> Bool -- magánhangzó függvény
isVowel x = elem x ['a', 'e', 'i', 'o', 'u']

isDig :: Char -> Bool -- számjegy függvény
isDig x = elem x ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9']

oppositeDirection :: Char -> Char
oppositeDirection 'N' = 'S'
oppositeDirection 'S' = 'N'
oppositeDirection 'W' = 'E'
oppositeDirection 'E' = 'W'
oppositeDirection x = x
