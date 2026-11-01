module Ex5 where
-- no code for Q1


-- for Q2:
frec x  =  if x <= 8 then 4 else x * frec (x `div` 6)



-- for Q3:
bonus []      =  6
bonus (x:xs)  =  x + 13 + bonus xs




--for Q4:
casef x
  | x < 5   =  2*x
  | x >= 5  = 2*x-1


