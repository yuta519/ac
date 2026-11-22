module ABC167 where

solveA :: String -> String -> String
solveA s t
  | s == init t = "Yes"
  | otherwise = "No"
