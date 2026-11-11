import Control.Parallel
import Control.DeepSeq

-- Original parallel quicksort implementation
quicksort :: (Ord a) => [a] -> [a]
quicksort []     = []
quicksort [x]    = [x]
quicksort (x:xs) =
    leftpartition `par` rightpartition `par` (leftpartition ++ (x:rightpartition))
  where
    leftpartition  = quicksort [y | y <- xs, y < x]
    rightpartition = quicksort [y | y <- xs, y >= x]

-- Helper function to force evaluation of a list
forceList :: [a] -> ()
forceList [] = ()
forceList (x:xs) = x `seq` forceList xs

-- Quicksort with forced evaluation
quicksortWithForce :: (Ord a) => [a] -> [a]
quicksortWithForce []     = []
quicksortWithForce [x]    = [x]
quicksortWithForce (x:xs) =
    forceList leftpartition `par` forceList rightpartition `par` (leftpartition ++ (x:rightpartition))
  where
    leftpartition  = quicksortWithForce [y | y <- xs, y < x]
    rightpartition = quicksortWithForce [y | y <- xs, y >= x]

main :: IO ()
main = do
    putStrLn "Running original parallel quicksort..."
    let list = reverse [1..1000]  -- Adjust size for quicker testing
    let sortedList = quicksort list
    putStrLn "Finished original quicksort!"
    print (take 10 sortedList)  -- Print first 10 elements

    putStrLn "Running quicksort with forced evaluation..."
    let forcedSortedList = quicksortWithForce list
    putStrLn "Finished quicksort with forced evaluation!"
    print (take 10 forcedSortedList)
