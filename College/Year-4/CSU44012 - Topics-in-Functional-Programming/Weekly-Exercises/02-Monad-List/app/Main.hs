module Main where

-- Part 1
-- Defining my own custom list type 'List', that has two constructors:
-- 'Nil' for an empty list and 'Cons' for constructing a non-empty list.
data List a = Nil | Cons a (List a)
  deriving (Show, Eq)

-- Functor instance for List
-- Implementing Functor so a function can be mapped over the elements of the list.
-- Below the 'fmap' function recursively applies the function to every element in the list.
instance Functor List where
  fmap _ Nil = Nil
  fmap f (Cons x xs) = Cons (f x) (fmap f xs)

-- Applicative instance for List
-- Applicative allows alist of functions to be applied to a list of values.
-- 'pure' creates a list with one element, and '<*>' applies each function in
-- one list to each element in the other.
instance Applicative List where
  pure x = Cons x Nil
  Nil <*> _ = Nil
  _ <*> Nil = Nil
  (Cons f fs) <*> xs = fmap f xs `append` (fs <*> xs)

-- Monad instance for List
-- The Monad instance allows for chaining computations that produce multiple results.
-- 'return' is the same as 'pure', and '>>=' applies a function to each element,
-- concatenating the results.
instance Monad List where
  return = pure
  Nil >>= _ = Nil
  (Cons x xs) >>= f = f x `append` (xs >>= f)

-- Helper function
-- This function concatenates two lists.
append :: List a -> List a -> List a
append Nil ys = ys
append (Cons x xs) ys = Cons x (append xs ys)

-- Example usage of custom list
exampleList :: List Int
exampleList = Cons 1 (Cons 2 (Cons 3 Nil))

-- Testing the Monad instance
-- This test doubles each element of the list using the Monad instance.
testMonad :: List Int
testMonad = do
  x <- Cons 1 (Cons 2 (Cons 3 Nil))
  return (x * 2)

-- An explanation for Part 1:
-- The Monad laws hold as follows:
-- 1) Left Identity: return a >>= f is the same as f a.
-- 2) Right Identity: m >>= return is the same as m.
-- 3) Associativity: (m >>= f) >>= g is the same as m >>= (\x -> f x >>= g).

-- Part 2: 
-- Custom Pair type
-- This data type represents a 2-tuple or pair.
data Pair a b = P a b
  deriving (Show, Eq)

-- Functor instance for Pair
-- Implementing Functor so a function can be mapped over the second element of the pair.
-- The first element is left unchanged.
instance Functor (Pair a) where
  fmap f (P x y) = P x (f y)

-- Applicative instance for Pair
-- Implementing Applicative for Pair, where the first element is a Monoid.
-- The 'pure' function creates a pair where the first element is 'mempty', and
-- '<*>' applies a function to the second element of the pair, while concatenating
-- the first elements using 'mappend'.
instance Monoid a => Applicative (Pair a) where
  pure x = P mempty x
  (P f g) <*> (P x y) = P (f `mappend` x) (g y)

-- An explanation for Part 2:
-- Functor Laws for Pair:
-- 1) Identity Law: fmap id (P a b) = P a (id b) = P a b
-- 2) Composition Law: fmap (f . g) (P a b) = P a (f (g b))
--    and fmap f (fmap g (P a b)) = fmap f (P a (g b)) = P a (f (g b))

-- We can't define an Applicative instance for Pair in the general case
-- because there isnt a natural way to combine the first elements. However, if the
-- first element is a Monoid, we can use 'mappend' to combine the first elements,
-- and apply the function to the second elements. This works because Monoid provides
-- a default identity element (mempty) and an associative operation (mappend).

-- Testing
main :: IO ()
main = do
    -- Part 1: Printing an example of the custom list and test Monad
    putStrLn "Part 1: Custom List Monad"
    print exampleList
    print testMonad
    
    -- Part 2: Testing Functor and Applicative with Pair
    let pair1 = P "Hello" 10
    let pair2 = P "World" 20
    let pairFunc = P "Function" (*2)
    
    putStrLn "\nPart 2: Custom Pair Functor and Applicative"
    -- Testing Functor
    print $ fmap (+1) pair1  -- P "Hello" 11
    
    -- Testing Applicative
    print $ pairFunc <*> pair2  -- P "FunctionWorld" 40
