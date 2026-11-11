{-# LANGUAGE OverloadedStrings #-}

module Main where

import Graphics.UI.Threepenny.Core
import qualified Graphics.UI.Threepenny as UI
import Text.Read (readMaybe)

main :: IO ()
main = startGUI defaultConfig setup

setup :: Window -> UI ()
setup window = do

    return window # set title "Calculator"

    -- Create the display
    display <- UI.input
        # set (attr "readonly") "true"
        # set style [("width", "260px"), ("height", "50px"), ("font-size", "20px"), ("text-align", "right")]

    -- Button labels
    let buttons =
            [ ["7", "8", "9", "/"]
            , ["4", "5", "6", "*"]
            , ["1", "2", "3", "-"]
            , ["0", "C", "=", "+"]
            ]

    -- Create buttons
    buttonElems <- mapM (mapM createButton) buttons

    -- Layout
    getBody window #+ [column [element display, myGrid buttonElems]]

    -- Initialize event handling
    let buttonMap = concat buttons
    onClick display buttonElems buttonMap

-- Create a single button with the given label
createButton :: String -> UI Element
createButton label = UI.button
    # set UI.text label
    # set style [("width", "60px"), ("height", "60px"), ("font-size", "18px")]

-- Create a grid layout for buttons
myGrid :: [[Element]] -> UI Element
myGrid rows = column $ map row rows
  where
    row elems = UI.div #. "row" #+ map element elems

-- Handle button clicks
onClick :: Element -> [[Element]] -> [String] -> UI ()
onClick display buttonElems buttonMap =
    mapM_ (uncurry $ attachClickHandler display) (zip (concat buttonElems) buttonMap)

-- Attach a click handler to a button
attachClickHandler :: Element -> Element -> String -> UI ()
attachClickHandler display button label =
    on UI.click button $ \_ -> do
        current <- get value display
        let newDisplay = case label of
                "C" -> ""                                     -- Clear the display
                "=" -> evaluate current                      -- Evaluate the input
                _   -> current ++ label                      -- Append button label
        element display # set value newDisplay

-- Evaluate a mathematical expression
evaluate :: String -> String
evaluate expr =
    case parseExpr expr of
        Just result -> show result                           -- Show the result if valid
        Nothing     -> "Error"                               -- Show "Error" if invalid

-- Parse and evaluate a mathematical expression
parseExpr :: String -> Maybe Double
parseExpr expr = evalTokens (tokenize expr)

-- Tokenize an expression into numbers and operators
tokenize :: String -> [String]
tokenize "" = []
tokenize (c:cs)
    | c `elem` ("+-*/" :: String) = [c] : tokenize cs        -- Operator token
    | otherwise = let (num, rest) = span (`notElem` ("+-*/" :: String)) (c:cs)
                  in num : tokenize rest                     -- Number token

-- Evaluate tokens from a parsed expression
evalTokens :: [String] -> Maybe Double
evalTokens [x] = readMaybe x
evalTokens (lhs:op:rhs:rest) = do
    l <- readMaybe lhs
    r <- readMaybe rhs
    result <- case op of
        "+" -> Just (l + r)
        "-" -> Just (l - r)
        "*" -> Just (l * r)
        "/" -> if r /= 0 then Just (l / r) else Nothing
        _   -> Nothing
    evalTokens (show result : rest)
evalTokens _ = Nothing
