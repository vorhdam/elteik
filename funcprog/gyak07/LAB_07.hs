module LAB_07 where

-- Beágyazott lista

startsWithOne :: [Integer] -> Bool
startsWithOne (1 : xs) = True
startsWithOne _ = False

findValueByKey :: (Eq a) => a -> [(a, b)] -> b
findValueByKey k [] = error "findValueByKey: the given key was not present in the dictionary"
findValueByKey k ((key, value) : xs)
  | k == key = value
  | otherwise = findValueByKey k xs

allOnes :: [Integer] -> Bool
allOnes [] = True
allOnes (1 : xs) = allOnes (xs)
allOnes _ = False

numOfEmpties :: [[a]] -> Integer
numOfEmpties [] = 0
numOfEmpties ([] : xs) = 1 + numOfEmpties (xs)
numOfEmpties (_ : xs) = numOfEmpties (xs)

numOfNonEmpties :: [[a]] -> Integer
numOfNonEmpties [] = 0
numOfNonEmpties ([] : xs) = numOfNonEmpties (xs)
numOfNonEmpties (_ : xs) = 1 + numOfNonEmpties (xs)

-- Végrekurzió

myLengthT :: [a] -> Int
myLengthT ls = lengthHelper ls 0
  where
    lengthHelper [] acc = acc
    lengthHelper (x : xs) acc = lengthHelper xs (acc + 1)

myReverseT :: [a] -> [a]
myReverseT ls = reverseHelper ls []
  where
    reverseHelper [] acc = acc
    reverseHelper (x : xs) acc = reverseHelper xs (x : acc)

mySum :: (Num a) => [a] -> a
mySum ls = sumHelper ls 0
  where
    sumHelper [] acc = acc
    sumHelper (x : xs) acc = sumHelper xs (x + acc)

myMaximum :: [Integer] -> Integer
myMaximum (x:xs) = maximumHelper xs x
  where 
    maximumHelper [] acc = acc
    maximumHelper (x : xs) acc
        | acc > x = maximumHelper xs acc
        | otherwise = maximumHelper xs x

