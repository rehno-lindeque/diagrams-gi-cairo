{-# LANGUAGE NoMonomorphismRestriction #-}

module ContextStackOverflow (diagram, main) where

import Diagrams.Prelude

import Diagrams.Backend.Cairo.CmdLine

line :: Diagram B
line = strokeT $ fromOffsets [r2 (1,0)]

diagram :: Diagram B
diagram = line

main :: IO ()
main = defaultMain diagram