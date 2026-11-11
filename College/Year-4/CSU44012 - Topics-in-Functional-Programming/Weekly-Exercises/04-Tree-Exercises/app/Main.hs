module Main where

-- Define the Tree data type
data Tree a = Leaf a
            | Node (Tree a) (Tree a)
    deriving Show

-- Function to count the number of nodes in the tree
count :: Tree a -> Integer
count (Leaf _) = 1
count (Node left right) = 1 + count left + count right

-- Function to calculate the depth of the tree
depth :: Tree a -> Integer
depth (Leaf _) = 1
depth (Node left right) = 1 + max (depth left) (depth right)

-- Function to flatten the tree into a list
flatten :: Tree a -> [a]
flatten (Leaf x) = [x]
flatten (Node left right) = flatten left ++ flatten right

-- Main function to test the above functions
main :: IO ()
main = do
    -- Create a sample tree
    let myTree = Node (Leaf 1) (Node (Leaf 2) (Leaf 3))
    
    -- Print the tree structure
    putStrLn $ "Tree: " ++ show myTree
    
    -- Test the count function
    putStrLn $ "Count of nodes: " ++ show (count myTree)
    
    -- Test the depth function
    putStrLn $ "Depth of tree: " ++ show (depth myTree)
    
    -- Test the flatten function
    putStrLn $ "Flattened tree: " ++ show (flatten myTree)
