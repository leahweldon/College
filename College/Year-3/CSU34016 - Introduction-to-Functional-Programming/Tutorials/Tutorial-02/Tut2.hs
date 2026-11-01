-- CSU34016 Tutorial 2: recovered list-concatenation solutions.
-- Curated from the original Tut2.hs; lecturer-provided identity template omitted.
module Tut2 where

-- Left-associated list concatenation.
lcat :: [[a]] -> [a]
lcat [] = []
lcat [xs] = xs
lcat (xs:ys:xss) = lcat ((xs ++ ys):xss)

-- Right-associated list concatenation.
rcat :: [[a]] -> [a]
rcat [] = []
rcat (xs:xss) = xs ++ rcat xss
