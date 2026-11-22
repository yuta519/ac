module Main (main) where

import ABC167
import IOUtils

main :: IO ()
main = do
  s <- getLine
  t <- getLine

  putStrLn $ solveA s t
