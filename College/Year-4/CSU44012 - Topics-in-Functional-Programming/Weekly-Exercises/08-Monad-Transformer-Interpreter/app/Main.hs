module Main where

import InterpreterBase
import qualified Data.Map as Map

main :: IO ()
main = do
    -- Initialize environment and store
    let env = Map.empty
    let store = Map.empty

    -- Run example program
    let ((result, finalStore), log) = runRun env store (exec exampleProgram)

    -- Print the results
    putStrLn "Execution Result:"
    print result
    putStrLn "\nFinal Store:"
    print finalStore
    putStrLn "\nExecution Log:"
    if null log
        then putStrLn "No log entries found!"
        else mapM_ putStrLn log
