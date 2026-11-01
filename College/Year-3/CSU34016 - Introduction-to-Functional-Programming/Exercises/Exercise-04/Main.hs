module Main where

import Ex4
import System.IO

-- Helper function to read numbers from a file
readNumbers :: FilePath -> IO [Integer] -- IO [Integer] is the return type
readNumbers filePath = do
    contents <- readFile filePath
    return $ map read $ lines contents

-- Helper function to write numbers to a file
writeNumbers :: FilePath -> [Integer] -> IO ()
writeNumbers filePath numbers = do
    let contents = unlines $ map show numbers
    writeFile filePath contents

main :: IO ()
main = do
    numbers <- readNumbers "input.dat"  -- Reads numbers as Integer
    let processedNumbers = zipWith ($) (cycle ops) numbers -- Applies the operations to the numbers
    writeNumbers "output.dat" processedNumbers -- Writes the processed numbers to file

    -- Print the processed numbers to console
    putStrLn "Processed Numbers:"
    mapM_ print processedNumbers -- mapM_ is like mapM but ignores the return value

    putStrLn "Processing complete."
