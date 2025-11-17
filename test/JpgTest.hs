{-# LANGUAGE NoMonomorphismRestriction #-}

module JpgTest (diagram, main) where

import Diagrams.Prelude
import Diagrams.Backend.Cairo.CmdLine

diagram :: Diagram B
diagram = image "test/phone.jpg" 470 377

main :: IO ()
main = defaultMain diagram