module LAB_11 where

myTakeWhile :: (a -> Bool) -> [a] -> [a]
myTakeWhile _ [] = []
myTakeWhile b (x : xs)
  | b x = x : myTakeWhile b xs
  | otherwise = []

myDropWhile :: (a -> Bool) -> [a] -> [a]
myDropWhile _ [] = []
myDropWhile b (x:xs)
  | b x = myDropWhile b xs
  | otherwise = (x:xs)

myIterate :: (a -> a) -> a -> [a]  
myIterate f e = e : myIterate f (f e)

fibPairs :: [(Integer, Integer)]
fibPairs = myIterate (\(a,b) -> (b, a+b)) (0,1)

myAny :: (a -> Bool) -> [a]{-véges-} -> Bool
myAny _ [] = False
myAny b (x:xs)
    | b x = True
    | otherwise = myAny b xs

myElem :: Eq a => a -> [a]{-véges-} -> Bool
myElem _ [] = False
myElem b (x:xs)
    | b == x = True
    | otherwise = myElem b xs

