module AdventOfCode2026Day2 where

import Data.List (elemIndex, group, sortOn)

main :: Int
main = start + rearrange order
  where
    order = filter (\c -> countOf c > 0) "rvbgyo"
    start = case order of
      (c : _) -> distance ['r', c]
      [] -> 0

-- distance ('r' : input)

input :: String
input = "rvbgrogovrbrgobrgbgrbvvgrovrogrggrrgbvrboborbgggbggrrgroggggobbrvorrborgrrvbgorrgbvggbbggrvvgroorgbbbvbgrrvbgvgrorgggvoggrrobgggbvggrggbvrbgorgrorgrgrrbbrborggrgbogbrgorvogrvobbgbggggbrbrrvbgggggrbovgvgobooovorvgovgrgrroovgrbgvgoovbgvgrrrorboogobgrvrvborrgrbgbvbovvbobvbggbggorbbrrbgbvbbrgooggrvgoobvgbvvgvvrvroobgbgrggvvorbrrogbrorogbgboggbgggrvgggovvbgbvoggvogrrorvbgggrrobrbvbvgrbgggvrrorrgggrrgobgrvrogvrrggrrgrgrbrbvrbbobooogbvbgggvbbggggrroovrbbvgbrgborgrggbrrvggvgbbrbgogbogvgovgrbbrvggogoggrrbgbggbgvvgoorbggbgvgogrbbrgbbbrgobvvbbbbbgrgbgoorobvogvbrrbbrbbrggbrovrvborrbrbroogrrgrgggvggvbgbvovgbbbrbgbrogggbvvrggvrvggbggvbggrbrggbroorbrbgrbrvbgvvggrobgvbrbvggrvgrbbbbgogbgrvoggobrrrgggvvrbbbrbbggrbrboobbbgogbbvrvvbbbrggvgbbbbggbggvvvgroggbvoggbgobrvbrvbgvgrrrgbgobrbgoggrrogvobggogggbrrbrogvoggbrgrvbgororgorrbbogggobggogobgbbggbvgrbgrrrgvbgborbggvrbvbrvrggbgrgobbrbborgbgggggrvbbrbrbggbbgrbobvgrrgrrbbgogvgrbbbobgbvrgvboobrorgvobgbboooggggrgrgr"

base = "roygbv"

distance :: String -> Int
distance [] = 0
distance [_] = 0
distance (x : y : z)
  | colorIndex x == colorIndex y = 6 + distance (y : z)
  | colorIndex x < colorIndex y = colorIndex y - colorIndex x + distance (y : z)
  | otherwise = colorIndex y - colorIndex x + 6 + distance (y : z)

colorIndex :: Char -> Int
colorIndex x = case elemIndex x base of
  Just n -> n
  Nothing -> error "unknown color"

countOf :: Char -> Int
countOf c = length (filter (== c) input)

rearrange :: String -> Int
rearrange [] = 0
rearrange [x] = 6 * (countOf x - 1)
rearrange (x : y : z) = 6 * (countOf x - 1) + distance (x : [y]) + rearrange (y : z)
