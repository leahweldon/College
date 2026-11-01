module Ex2 where

add :: Int -> Int -> Int
add x y = (x+y) `mod` 65563

mul :: Int -> Int -> Int
mul x y
  | p == 0    = 1
  | otherwise = p
  where p = (x*y) `mod` 65563

-- DON'T RENAME THE SPECIFIED FUNCTIONS (f1..fN)
-- DON'T MODIFY ANYTHING ABOVE THIS LINE

-- Q1 (3 marks)
f1 :: [a] -> [a]
-- returns a list of every 128th element of its input
f1 xs = [x | (x, i) <- zip xs [1..], i `mod` 128 == 0]

-- Q2 (3 marks)
f2 :: [Int] -> Int
-- sums every 271st element of its input
f2 ns = sum [x | (x, i) <- zip ns [1..], i `mod` 271 == 0]

-- Q3 (4 marks)
f3 :: [Int] -> Int
-- multiplies every 355th element of its input
f3 ns = foldl mul 1 [x | (x, i) <- zip ns [1..], i `mod` 355 == 0]

-- Q4 (8 marks)
f4 :: [Maybe Int] -> (Int,[Maybe Int])
-- Operation Table (See Exercise2 description on BB)
--    ___________________________________________
--    | opcode | operation | operands | Nothing |
--    -------------------------------------------
--    |   54   |    add    | fixed 6  | term    |
--    |   47   |    add    | fixed 5  | skip    |
--    |   34   |    add    | fixed 6  | 3       |
--    |   31   |    add    | stop@ 5  | term    |
--    |   71   |    add    | stop@ 6  | skip    |
--    |   77   |    add    | stop@ 3  | 8       |
--    |   39   |    mul    | fixed 5  | term    |
--    |   35   |    mul    | fixed 4  | skip    |
--    |   64   |    mul    | fixed 6  | 7       |
--    |   99   |    mul    | stop@ 3  | term    |
--    |   21   |    mul    | stop@ 6  | skip    |
--    |   40   |    mul    | stop@ 4  | 7       |
--    -------------------------------------------

f4 mis = let (acc, rest) = foldl process (0, mis) mis 
  in (acc, rest)
  where 
    process (accumulator, list) _ =
      let ops = skipUntilOpcode list
      in if null ops
         then (accumulator, [])
         else let Just op = head ops
                  maybeOperation = decodeOpcode op
              in case maybeOperation of
                  Just operation -> processOperands accumulator operation (tail ops)
                  Nothing -> (accumulator, tail ops) -- handle error case by moving on

-- Q5 (2 marks)
f5 :: [Maybe Int] -> [Int]
-- uses f4 to process all the opcodes in the maybe list,
-- by repeatedly applying it to the leftover part
f5 mis = let (result, rest) = f4 mis
  in if null rest 
     then [result]
     else result : f5 rest

-- add extra material below here
-- e.g.,  helper functions, test values, etc. ...

--skipUntilOpcode: This function skips until it finds a valid opcode
skipUntilOpcode :: [Maybe Int] -> [Maybe Int]
skipUntilOpcode [] = []
skipUntilOpcode (m@(Just op):xs) 
  | isOpcode op = m:xs
  | otherwise   = skipUntilOpcode xs
skipUntilOpcode (Nothing:xs) = skipUntilOpcode xs

isOpcode :: Int -> Bool
isOpcode op = op `elem` [54,47,34,31,71,77,39,35,64,99,21,40]

--decodeOpcode: This function decodes opcode to determine operation,
-- perand processing mode, and handling for corrupted values
type Operation = (Int -> Int -> Int, OperandMode, NothingHandling)

data OperandMode = Fixed Int | StopAt Int
data NothingHandling = Term | Skip | DefaultValue Int

decodeOpcode :: Int -> Maybe Operation
decodeOpcode 54 = Just (add, Fixed 6, Term)
decodeOpcode 47 = Just (add, Fixed 5, Skip)
decodeOpcode 34 = Just (add, Fixed 6, DefaultValue 3)
decodeOpcode 31 = Just (add, StopAt 5, Term)
decodeOpcode 71 = Just (add, StopAt 6, Skip)
decodeOpcode 77 = Just (add, StopAt 3, DefaultValue 8)
decodeOpcode 39 = Just (mul, Fixed 5, Term)
decodeOpcode 35 = Just (mul, Fixed 4, Skip)
decodeOpcode 64 = Just (mul, Fixed 6, DefaultValue 7)
decodeOpcode 99 = Just (mul, StopAt 3, Term)
decodeOpcode 21 = Just (mul, StopAt 6, Skip)
decodeOpcode 40 = Just (mul, StopAt 4, DefaultValue 7)
decodeOpcode _  = Nothing

--processOperands: This function handles operand processing 
--based on operand mode and corrupted value handling
processOperands :: Int -> Operation -> [Maybe Int] -> (Int, [Maybe Int])
processOperands acc (op, Fixed n, nh) xs = processFixed acc op n nh xs
processOperands acc (op, StopAt k, nh) xs = processStopAt acc op k nh xs

processFixed :: Int -> (Int -> Int -> Int) -> Int -> NothingHandling -> [Maybe Int] -> (Int, [Maybe Int])
processFixed acc op 0 nh xs = (acc, xs)
processFixed acc op n nh (Just x:xs) = processFixed (op acc x) op (n-1) nh xs
processFixed acc op _ Term (Nothing:_) = (acc, [])
processFixed acc op n Skip (Nothing:xs) = processFixed acc op n Skip xs
processFixed acc op n (DefaultValue v) (Nothing:xs) = processFixed (op acc v) op (n-1) (DefaultValue v) xs

processStopAt :: Int -> (Int -> Int -> Int) -> Int -> NothingHandling -> [Maybe Int] -> (Int, [Maybe Int])
processStopAt acc op stopVal nh (Just x:xs) 
  | x == stopVal = (acc, xs)
  | otherwise    = processStopAt (op acc x) op stopVal nh xs
processStopAt acc op _ Term (Nothing:_) = (acc, [])
processStopAt acc op stopVal Skip (Nothing:xs) = processStopAt acc op stopVal Skip xs
processStopAt acc op stopVal (DefaultValue v) (Nothing:xs) = processStopAt (op acc v) op stopVal (DefaultValue v) xs








