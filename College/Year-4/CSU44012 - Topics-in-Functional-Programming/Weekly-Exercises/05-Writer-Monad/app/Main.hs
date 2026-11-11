module Main where

--Part 1
-- Writer monad
newtype Writer a = Writer { runWriter :: ([String], a) }

-- Functor instance for Writer
instance Functor Writer where
  fmap f (Writer (log, x)) = Writer (log, f x)

-- Applicative instance for Writer
instance Applicative Writer where
  pure x = Writer ([], x)
  (Writer (log1, f)) <*> (Writer (log2, x)) = Writer (log1 ++ log2, f x)

-- Monad instance for Writer
instance Monad Writer where
  return = pure
  (Writer (log1, x)) >>= f = 
    let (Writer (log2, y)) = f x
    in Writer (log1 ++ log2, y)

-- Function to log a message
tell :: String -> Writer ()
tell msg = Writer ([msg], ())

-- Example of Writer computation
example :: Writer Int
example = do
  tell "entry 1"
  tell "entry 2"
  return (1 + 1)

--Part 2
-- The Writer monad can be generalized so that the log can be of any type and
-- not just a list of strings. This can be done by introducing a type
-- parameter 'w' for the log type. The only requirement is that the log type
-- must be a Monoid. The Monoid type class provides:
-- 1. `mempty` - The identity element (empty log).
-- 2. `mappend` - A function to combine two logs.
-- This allows different types to be used for logging, as long as the log
-- type implements Monoid.

-- Generalized Writer monad with log type 'w'
newtype WriterGen w a = WriterGen { runWriterGen :: (w, a) }

-- Functor instance
instance Functor (WriterGen w) where
  fmap f (WriterGen (log, x)) = WriterGen (log, f x)

-- Applicative instance
instance Monoid w => Applicative (WriterGen w) where
  pure x = WriterGen (mempty, x)
  (WriterGen (log1, f)) <*> (WriterGen (log2, x)) = WriterGen (log1 `mappend` log2, f x)

-- Monad instance
instance Monoid w => Monad (WriterGen w) where
  return = pure
  (WriterGen (log1, x)) >>= f =
    let (WriterGen (log2, y)) = f x
    in WriterGen (log1 `mappend` log2, y)

-- Works with any Monoid type
tellGen :: Monoid w => w -> WriterGen w ()
tellGen msg = WriterGen (msg, ())

-- Example 
exampleGen :: WriterGen [String] Int
exampleGen = do
  tellGen ["entry 1"]
  tellGen ["entry 2"]
  return (1 + 1)

-- Part 2 Explanation
-- In thE generalized version of the Writer monad a type parameter 'w' is used
-- for the log, allowing the log to be of any type. To be able to
-- combine logs, we require that 'w' be a Monoid. This Monoid type class
-- provides 'mempty' for an empty log and 'mappend' for combining logs.
-- The problem that can arise trying to generalize the Writer monad is that
-- not all types support combining. By restricting the log type to Monoid,
-- this solve this problem, since Monoid provides a way to combine logs and
-- create an empty log.
-- If you tried to generalize the Writer monad without the Monoid constraint
-- you wouldn't be able to concatenate logs in a meaningful way.


-- Main
main :: IO ()
main = do
  -- Part 1 Example
  putStrLn "Part 1: Writer with String Log"
  let (log, result) = runWriter example
  putStrLn "Log:"
  mapM_ putStrLn log
  putStrLn $ "Result: " ++ show result

  -- Part 2 Example
  putStrLn "\nPart 2: Generalized Writer with List Log"
  let (log2, result2) = runWriterGen exampleGen
  putStrLn "Log:"
  mapM_ putStrLn log2
  putStrLn $ "Result: " ++ show result2
