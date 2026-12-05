module HAZI_10 where

data Privilege = Unprivileged | Admin deriving (Show, Eq)
data Cookie = LoggedIn String Privilege | LoggedOut deriving (Show, Eq)

db :: [(String, String, Privilege)]
db = [("dumbledore","abracadabra",Unprivileged), ("root", "secret", Admin), ("bela", "korte", Unprivileged)]

register :: String -> String -> Cookie -> [(String, String, Privilege)] -> [(String, String, Privilege)]
register name pass (LoggedIn _ Admin) database = (name, pass, Unprivileged) : database
register _ _ _ database = database

getUser :: String -> [(String, String, Privilege)] -> Maybe (String, Privilege)
getUser _ [] = Nothing
getUser user ((name, pass, priv):xs)
  | user == name = Just (pass, priv)
  | otherwise = getUser user xs

login :: String -> String -> [(String, String, Privilege)] -> Cookie
login name pass database = checkUser (getUser name database)
  where
    checkUser Nothing = LoggedOut
    checkUser (Just (storedPass, priv))
      | storedPass == pass = LoggedIn name priv
      | otherwise          = LoggedOut