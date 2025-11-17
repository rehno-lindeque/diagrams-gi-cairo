{-# LANGUAGE NoMonomorphismRestriction #-}

module Image (diagram, main) where

import Diagrams.Prelude
import Diagrams.Backend.Cairo.CmdLine

daisyD :: Diagram B
daisyD = image "test/daisy-duck.png" 400 400

daisy :: Diagram B
daisy = mconcat . take 20 . iterate (rotateBy (1/15)) . alignB $ daisyD

diagram :: Diagram B
diagram = pad 1.1 daisy

main :: IO ()
main = defaultMain diagram