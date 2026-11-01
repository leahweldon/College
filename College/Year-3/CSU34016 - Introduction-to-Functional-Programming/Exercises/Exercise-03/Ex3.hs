module Ex3 where

--required for all Qs:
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
find :: String -> Dict -> Maybe Float
find s [] = Nothing
find s ((t,f):d)
  | s==t       =  Just f
  | otherwise  =  find s d

-- DON'T RENAME THE SPECIFIED TYPES OR FUNCTIONS
-- DON'T MODIFY ANYTHING ABOVE THIS LINE

-- Q1 (8 marks)
-- implement the following function (which may have runtime errors):
eval :: Dict -> GExpr -> Float
eval dict (Value x) = x   -- If it is a value, return it directly
eval dict (VarNm s) = case find s dict of -- If it is a variable, find it in dictionary
                        Just v -> v    -- Found in dictionary
                        Nothing -> error "Variable not found" -- Not found in dictionary
eval dict (Ratio e1 e2) = eval dict e1 / eval dict e2   -- If it is a ratio, evaluate both sides and divide
eval dict (Addition e1 e2) = eval dict e1 + eval dict e2 -- If it is an addition, evaluate both sides and add
eval dict (AbsVal e) = abs $ eval dict e -- If it is an absolute value, evaluate the expression and take absolute value
eval dict (Not e) = if eval dict e == 0.0 then 1.0 else 0.0 -- If it is a not, evaluate the expression and return 1 if it is 0, otherwise return 0
eval dict (NEql e1 e2) = if eval dict e1 /= eval dict e2 then 1.0 else 0.0 -- If it is a not equal, evaluate both sides and return 1 if they are not equal, otherwise return 0
eval dict (IsNull e) = if eval dict e == 0.0 then 1.0 else 0.0 -- If it is a is null, evaluate the expression and return 1 if it is 0, otherwise return 0


-- Q2 (8 marks)
-- implement the following function (which always returns a value):
meval :: Dict -> GExpr -> Maybe Float
meval dict (Value x) = Just x -- If it is a value, return it directly
meval dict (VarNm s) = find s dict -- If it is a variable, find it in dictionary
meval dict (Ratio e1 e2) = case (meval dict e1, meval dict e2) of -- If it is a ratio, evaluate both sides and divide
                             (Just v1, Just v2) -> if v2 == 0 then Nothing else Just (v1 / v2) -- If the denominator is 0, return Nothing
                             _ -> Nothing
meval dict (Addition e1 e2) = case (meval dict e1, meval dict e2) of -- If it is an addition, evaluate both sides and add
                                (Just v1, Just v2) -> Just (v1 + v2) -- If both sides are evaluated, return the sum
                                _ -> Nothing -- If either side is not evaluated, return Nothing
meval dict (AbsVal e) = fmap abs (meval dict e) -- If it is an absolute value, evaluate expression and take absolute value
meval dict (Not e) = fmap (\v -> if v == 0.0 then 1.0 else 0.0) (meval dict e) -- If not, evaluate expression and return 1 if it is 0, otherwise return 0
meval dict (NEql e1 e2) = case (meval dict e1, meval dict e2) of -- If it is a not equal, evaluate both sides and return 1 if they are not equal, otherwise return 0
                            (Just v1, Just v2) -> Just (if v1 /= v2 then 1.0 else 0.0) 
                            _ -> Nothing -- If either side is not evaluated, return Nothing
meval dict (IsNull e) = fmap (\v -> if v == 0.0 then 1.0 else 0.0) (meval dict e) -- If it is a is null, evaluate the expression and return 1 if it is 0, otherwise return 0


-- Q3 (4 marks)
-- Laws of Arithmetic for this question:
--    x + 0 = x
--    0 + x = x
--    x - 0 = x
--    x - x = 0
--    x * 0 = 0
--    1 * x = x
-- The following function should implement the two laws applicable
-- for *your* GExpr datatype.
simp :: GExpr -> GExpr
simp (Addition (Value 0) e) = simp e -- If left operand is 0, return simplified right operand
simp (Addition e (Value 0)) = simp e -- If right operand is 0, return simplified left operand
simp (Ratio e (Value 1)) = simp e -- Division if  denominator is 1
simp (Ratio (Value 0) _) = Value 0 -- Division if numerator is 0
simp (Ratio e1 e2) = if e1 == e2 then Value 1 else Ratio (simp e1) (simp e2) -- Division if numerator is equal to denominator
simp e = e  -- Default case is to return the expression itself

-- add extra material below here
-- e.g.,  helper functions, test values, etc. ...

-- Created test values and tests for Q1, Q2 and Q3

-- Test values for Q1
-- sample dictionary = let d = [("x", 10.0), ("y", 20.0)]
--eval d (Value 5) : should return 5.0
--eval d (VarNm "x") : should return 10.0
--eval d (Addition (Value 5) (Value 3)) : should return 8.0
-- eval d (VarNm "z") : should result error "Variable not found"
--eval d (AbsVal (Value (-10))) : should return 10.0
--eval d (Ratio (Value 10) (Value 2)) : should return 5.0
--eval d (Ratio (Value 5) (Value 0)) : should result in an error due to division by zero
--eval d (Not (Value 0)) : should return 1.0 (as 0 represents False)
--eval d (NEql (Value 5) (Value 5)) : should return 0.0 (as 5 equals 5)
--eval d (IsNull (Value 0)) : should return 1.0 (as 0 is considered False)

-- Test values for Q2
-- sample dictionary = let d = [("x", 10.0), ("y", 20.0)]
-- Define a sample dictionary
--meval d (Value 5) : should return Just 5.0
-- meval d (VarNm "x") : should return Just 10.0
--meval d (Addition (Value 5) (Value 3)) : should return Just 8.0
--meval d (VarNm "z") : should return Nothing
--meval d (AbsVal (Value (-10))) : should return Just 10.0
--meval d (Ratio (Value 10) (Value 2)) : should return Just 5.0
--meval d (Ratio (Value 5) (Value 0)) : should return Nothing
--meval d (Not (Value 0)) : should return Just 1.0 (as 0 represents False)
--meval d (NEql (Value 10) (Value 10)) : should return Just 0.0 (as 10 equals 10)
--meval d (IsNull (Value 0)) : should return Just 1.0 (as 0 is considered False)

-- Test values for Q3
-- sample dictionary = let d = [("x", 10.0), ("y", 20.0)]
--eval d (simp (Addition (Value 0) (Value 5))) : should return 5.0
--eval d (simp (Addition (VarNm "x") (Value 0))) : should return 10.0
--eval d (simp (Ratio (Value 0) (VarNm "y"))) : should return 0.0
--eval d (simp (Ratio (VarNm "x") (Value 1))) : should return 10.0
--eval d (simp (Ratio (VarNm "x") (VarNm "x"))) : should return 1.0
--eval d (simp (Addition (VarNm "x") (VarNm "y"))) : should return 30.0 (no simplification occurs)
--eval d (simp (Addition (Ratio (Value 0) (VarNm "y")) (Value 5))) : should return 5.0
--eval d (simp (Addition (Value 0) (Addition (VarNm "x") (Value 0)))) : should return 10.0
--eval d (simp (AbsVal (Value (-10)))) : should return 10.0

