module Main where
    
--Question 1
-- f1: Runs list of IO actions
f1 :: [IO a] -> IO a
f1 [] = return (error "Empty list") --If the list is empty, this returns an error.
f1 [x] = x                          --If there’s only one action in the list, just return it.
f1 (x:xs) = x >> f1 xs  --For multiple actions, the >> operator sequences the actions. This runs x first, then runs the rest of list with f1 xs.

--Question 2
--This will print "hello" by running each IO action (putChar) in sequence.

--Question 3
--let a = f1 actions:
--This doesn’t run f1 actions yet as it’s just a binding of a to the IO action. The action is not executed until you use it in a context where it must run.
--let b = if True then putChar 'a' else putChar 'b':
--Since True is hardcoded, this means b is bound to putChar 'a'. Like a, b is just a binding—it’s not executed yet.
--putStr "Hi there":
--This is the only IO action actually executed. The actions a and b aren’t executed because they are not used in any subsequent IO context.
-- This will print "Hi there" to the console.

--Question 4
-- while: Runs action repeatedly until it returns False
while :: IO Bool -> IO ()
while action = do
    result <- action
    if result
      then while action
      else return ()
--If the result is True it recursively calls while to repeat the action.
--If the result is False it stops the loop and returns ().

--Question 5
-- f2: Runs list of IO actions and collects results
f2 :: [IO a] -> IO [a]
f2 [] = return []
f2 (x:xs) = do
    result <- x
    rest <- f2 xs
    return (result:rest)
-- Example: Read 10 characters from console
read10 :: IO String
read10 = f2 $ take 10 (repeat getChar)
--Creates list of 10 getChar actions and f2 collects 10 characters into a string.


main :: IO ()
main = do
    -- Example: Running f1 with list of putChar actions
    f1 [putChar 'h', putChar 'e', putChar 'l', putChar 'l', putChar 'o']
    
    -- Example: Using the while loop
    while (do putStrLn "Enter 1 to continue, 0 to stop:"
              input <- getLine
              return (input == "1"))
    
    -- Example: Read 10 characters
    result <- read10
    putStrLn $ "You entered: " ++ result
