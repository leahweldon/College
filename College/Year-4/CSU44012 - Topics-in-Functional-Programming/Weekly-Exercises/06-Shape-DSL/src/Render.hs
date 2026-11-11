module Render(Window,defaultWindow,samples,render) where
import Codec.Picture
import Shapes


--  A window specifies what part of the world to render and at which
--  resolution.
--  Values are top left & bottom right corner to be rendered,
--             and the size of the output device to render into
data Window = Window Point Point (Int,Int)

-- Default window renders a small region around the origin into
-- a 100x100 pixel image
-- Note the comment below on the 'render' function. If you increase
-- the size of the output image to around 500 by 500 you'll see what
-- I mean by inefficient
defaultWindow :: Window
defaultWindow = Window (point (-1.5) (-1.5)) (point 1.5 1.5) (500,500)


-- Generate a list of evenly spaced samples between two values.
-- e.g. samples -1.5 +1.5 25 generates 25 samples evenly spaced
--      between the two bounds: [ -1.5, -1.375, -1.25 ... ]
samples :: Double -> Double -> Int -> [Double]
samples c0 c1 n = take n [ c0, c0 + (c1-c0) / fromIntegral (n-1) .. ]

-- Generate the matrix of points corresponding to the pixels of a window.
pixels :: Window -> [[Point]]
pixels (Window p0 p1 (w,h)) =
  [ [ point x y | x <- samples (getX p0) (getX p1) w ]
                | y <- reverse $ samples (getY p0) (getY p1) h
  ]

-- generate list of all screen coordinates in window
coords :: Window -> [[(Int,Int)]]
coords (Window _ _ (w,h)) = [ [(x,y) | x <- [0..w]] | y <- [0..h] ]

-- render a drawing into an image, then save into a file
-- NB: the lookup1 function is a VERY inefficient way to convert screen coordinates to drawing
--     coordinates! It should be possible to do this in O(1) time, not O(N) time!!
--     If you enlarge the viewport in defaultWindow from 50x50 to 500x500 then you will see the problem.

-- Compute the world coordinate for a given pixel coordinate
pixelToWorld :: Window -> (Int, Int) -> Point
pixelToWorld (Window p0 p1 (w, h)) (x, y) =
    let fx = fromIntegral x / fromIntegral w
        fy = fromIntegral y / fromIntegral h
        wx = getX p0 + fx * (getX p1 - getX p0)
        wy = getY p0 + fy * (getY p1 - getY p0)
    in point wx wy

render :: String -> Window -> Drawing -> IO ()
render path win sh = writePng path $ generateImage pixRenderer w h
    where
      Window _ _ (w,h) = win

      -- Render each pixel by calculating its world coordinate and checking if it's inside the shape
      pixRenderer x y = PixelRGB8 c c c
        where
        worldCoord = pixelToWorld win (x, y)
        c = colorForImage worldCoord

    -- Function to determine the color based on whether the point is inside the shape
      colorForImage p
        | p `inside` sh = 255
        | otherwise = 0

 
     -- pixRenderer x y = PixelRGB8 c c c where c = colorForImage $ mapPoint win (x,y)

     -- mapPoint :: Window -> (Int,Int) -> Point
     -- mapPoint _ p = lookup1 p locations

    --  lookup1 :: (Int,Int) -> [((Int,Int), Point)] -> Point
     -- lookup1 a m = case lookup a m of
     --                 Nothing -> point 0 0
     --                 Just x  -> x

     -- locations :: [ ((Int,Int), Point) ]
    --  locations = concat $ zipWith zip (coords win) (pixels win)
    --  colorForImage p | p `inside` sh = 255
     --                 | otherwise     = 0
