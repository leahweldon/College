module Main where

import Codec.Picture       -- JuicyPixels library
import Data.Complex         -- For complex number operations

-- Mandelbrot function
mandelbrot :: RealFloat a => Complex a -> Int
mandelbrot c = length $ take 255 $ takeWhile (\z -> magnitude z <= 2) $ iterate (\z -> z * z + c) 0

-- Generate a black-and-white pixel color based on the number of iterations
mandelbrotColor :: Int -> Pixel8
mandelbrotColor n = if n == 255 then 0 else fromIntegral (255 - n)

-- Rendering the Mandelbrot set
mandelbrotImage :: Int -> Int -> Image Pixel8
mandelbrotImage width height = generateImage pixelRenderer width height
  where
    -- Defining rendering window
    xmin, xmax, ymin, ymax :: Double
    xmin = -2.0
    xmax = 1.0
    ymin = -1.5
    ymax = 1.5
    
    -- Calculating scale for each pixel
    deltaX = (xmax - xmin) / fromIntegral width
    deltaY = (ymax - ymin) / fromIntegral height

    -- Rendering each pixel based on its corresponding complex number
    pixelRenderer x y =
      let real = xmin + fromIntegral x * deltaX
          imag = ymin + fromIntegral y * deltaY
          c = real :+ imag
      in mandelbrotColor $ mandelbrot c

-- Main 
main :: IO ()
main = do
  let width = 800
      height = 600
  savePngImage "mandelbrot.png" (ImageY8 (mandelbrotImage width height))
  putStrLn "Mandelbrot set rendered to mandelbrot.png!"
