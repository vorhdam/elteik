module HAZI_09 where

data USTime = AM Int Int | PM Int Int deriving (Eq, Show)
data Time = T Int Int deriving (Eq, Show, Ord)

uSTime2Time :: USTime -> Time
uSTime2Time (AM 12 m) = T 0 m
uSTime2Time (AM h m)  = T h m
uSTime2Time (PM 12 m) = T 12 m
uSTime2Time (PM h m)  = T (h + 12) m

timeToMins :: Time -> Int
timeToMins (T h m) = h * 60 + m

minsToTime :: Int -> Time
minsToTime totalMins = T (totalMins `div` 60) (totalMins `mod` 60)

timeDiff :: Time -> Time -> Time
timeDiff t1 t2
  | timeToMins t2 >= timeToMins t1  = minsToTime (timeToMins t2 - timeToMins t1)
  | otherwise = minsToTime (24 * 60 - timeToMins t1 + timeToMins t2)

countWithinOneHour :: Time -> [Time] -> Int
countWithinOneHour t ts = length [x | x <- ts, timeDiff t x < T 1 0]