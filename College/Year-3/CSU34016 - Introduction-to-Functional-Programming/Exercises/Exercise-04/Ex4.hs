module Ex4 where

--required for Q1
data GExpr -- the expression datatype
  = Value Float -- floating-point value
  | VarNm String -- variable/identifier name
  | Ratio GExpr GExpr -- divide first by second
  | Addition GExpr GExpr -- adds both together
  | AbsVal GExpr -- absolute value
  -- the following are boolean expressions (using numbers)
  -- the number 0.0 represents False, all others represent True.
  | Not GExpr -- logical not
  | NEql GExpr GExpr -- True if both are different
  | IsNull GExpr -- True if numeric value is zero
  deriving (Eq,Ord,Show)

type Dict = [(String,Float)]
insert :: String -> Float -> Dict -> Dict
insert s f d = (s,f):d
find :: MonadFail m => String -> Dict -> m Float
find s [] = fail (s++" not found")
find s ((t,f):d)
  | s==t       =  return f
  | otherwise  =  find s d

-- required for Q2
x `incfst` _  =  x + 1
_ `incsnd` y  =  1 + y
type Thing = ([Float],Float)

-- required for all Qs:

-- DON'T RENAME THE SPECIFIED TYPES OR FUNCTIONS
-- DON'T MODIFY ANYTHING ABOVE THIS LINE

-- Q1 (8 marks)
-- implement the following function (which always returns a value):
mdeval :: MonadFail m => Dict -> GExpr -> m Float
mdeval dict (Value v)      = return v
mdeval dict (VarNm s)      = find s dict
mdeval dict (Ratio e1 e2)  = do
  v1 <- mdeval dict e1
  v2 <- mdeval dict e2
  if v2 == 0 then fail "Division by zero" else return (v1 / v2)
mdeval dict (Addition e1 e2) = do
  v1 <- mdeval dict e1
  v2 <- mdeval dict e2
  return (v1 + v2)
mdeval dict (AbsVal e)     = fmap abs (mdeval dict e)
mdeval dict (Not e)        = fmap (\v -> if v == 0 then 1 else 0) (mdeval dict e)
mdeval dict (NEql e1 e2)   = do
  v1 <- mdeval dict e1
  v2 <- mdeval dict e2
  return (if v1 /= v2 then 1 else 0)
mdeval dict (IsNull e)     = fmap (\v -> if v == 0 then 1 else 0) (mdeval dict e)

-- Q2 (8 marks)
-- Consider the following four recursive pattern definitions:
len :: Int -> [Int] -> Int
len z []     = z
len z (x:xs) = len (z `incfst` x) xs
sumup :: Int -> [Int] -> Int
sumup sbase []     = sbase
sumup sbase (n:ns) = sumup (sbase + n) ns
prod :: Int -> [Int] -> Int
prod mbase []     = mbase
prod mbase (n:ns) = prod (mbase * n) ns
cat :: [Thing] -> [[Thing]] -> [Thing]
cat pfx []     = pfx
cat pfx (xs:xss) = cat (pfx ++ xs) xss

-- They all have the same abstract pattern,
-- as captured by the following Higher Order Function (HOF):
foldL z _ [] = z
foldL z op (x:xs) = foldL (z `op` x) op xs

-- We can gather the `z` and `opr` arguments into a tuple: (op,z)
-- which allows us to construct a call to foldL as:
dofold (op,z) = foldL z op

-- Your task is to complete the tuples below,
-- so that `dofold` can be used to implement the fns. above.

-- dofold lenTuple = len
lenTuple :: (Int -> Int -> Int,Int)
lenTuple = (incfst, 0)

-- dofold sumupTuple = sumup
sumupTuple :: (Int -> Int -> Int,Int)
sumupTuple = ((+), 0)

-- dofold prodTuple = prod
prodTuple :: (Int -> Int -> Int,Int)
prodTuple = ((*), 1)

-- dofold catTuple = cat
catTuple :: ([Thing] -> [Thing] -> [Thing],[Thing])
catTuple = ((++), [])

-- Q3 (11 marks)
sub = subtract -- shorter!
ops = [(sub 26),(31-),(26-),(sub 28),(29-),(+26),(*31),(+23),(sub 29),(*20),(30-),(sub 29)]

-- (!) This question requires modifying Main.hs
-- See, and/or compile and run Main.hs for further details

-- add extra material below here
-- e.g.,  helper functions, test values, etc. ...

-- Testing section for mdeval ( Q1 )
-- Helper function for testing
testMdeval :: String -> Dict -> GExpr -> Float -> String
testMdeval testName dict expr expected =
  case mdeval dict expr of
    Just result -> if result == expected
                   then testName ++ ": Test passed."
                   else testName ++ ": Test failed. Expected " ++ show expected ++ ", got " ++ show result
    Nothing -> testName ++ ": Test failed due to MonadFail"

-- Test cases
testCases :: [String]
testCases = [
  testMdeval "Test 1 - Basic Value" [] (Value 5) 5,
  testMdeval "Test 2 - Addition" [] (Addition (Value 2) (Value 3)) 5,
  testMdeval "Test 3 - Variable Lookup" [("x", 5)] (VarNm "x") 5,
  testMdeval "Test 4 - Division" [] (Ratio (Value 6) (Value 3)) 2,
  testMdeval "Test 5 - Error Handling" [] (Ratio (Value 6) (Value 0)) 0 -- Expected to fail due to division by zero
  ]

-- Function to run all tests
runTests :: IO ()
runTests = mapM_ putStrLn testCases

-- Testing section for Q2
-- Test function for Q2
testDofold :: (Eq b, Show b, Show a) => String -> ((b -> a -> b, b), [a]) -> b -> String
testDofold testName (tuple, list) expected =
  let result = dofold tuple list
  in if result == expected
     then testName ++ ": Test passed."
     else testName ++ ": Test failed. Expected " ++ show expected ++ ", got " ++ show result

-- Test cases for dofold
testCasesQ2 :: [String]
testCasesQ2 = [
  testDofold "Test 1 - Length" (lenTuple, [1,2,3,4]) 4,
  testDofold "Test 2 - Sumup" (sumupTuple, [1,2,3,4]) 10,
  testDofold "Test 3 - Product" (prodTuple, [1,2,3,4]) 24,
  testDofold "Test 4 - Concatenation" 
             (catTuple, [[([1,2],0)], [([3,4],0)], [([5,6],0)]]) 
             [([1,2],0), ([3,4],0), ([5,6],0)]
  ]

-- Function to run all Q2 tests
runTestsQ2 :: IO ()
runTestsQ2 = mapM_ putStrLn testCasesQ2


