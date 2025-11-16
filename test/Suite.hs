{-# LANGUAGE NoMonomorphismRestriction #-}
{-# LANGUAGE FlexibleContexts #-}

module Main where

import Test.Tasty
import Test.Tasty.Golden
import System.FilePath ((</>))
import System.Directory (createDirectoryIfMissing)

import Diagrams.Prelude
import Diagrams.Backend.Cairo

-- Import test diagrams
import qualified Opacity
import qualified Shear
import qualified NegStrut
import qualified AttrTest

main :: IO ()
main = defaultMain tests

tests :: TestTree
tests = testGroup "Golden Tests"
  [ opacityTest
  , shearTest
  , negStrutTest
  , attrTest
  ]

-- Test output directory
testOutputDir :: FilePath
testOutputDir = "test" </> "test-output"

-- Golden output directory
goldenDir :: FilePath
goldenDir = "test" </> "golden-output"

-- Helper to create a golden test for a diagram
goldenDiagramTest :: String -> Diagram B -> TestTree
goldenDiagramTest name diagram =
  goldenVsFile
    name                                    -- test name
    (goldenDir </> name ++ ".png")         -- golden file
    (testOutputDir </> name ++ ".png")     -- output file
    (renderTest name diagram)              -- action to generate output

-- Render a diagram to a file for testing
renderTest :: String -> Diagram B -> IO ()
renderTest name diagram = do
  createDirectoryIfMissing True testOutputDir
  let outFile = testOutputDir </> name ++ ".png"
      sizeSpec = dims2D 400 400
  renderCairo outFile sizeSpec diagram

-- Individual test definitions (imported from test/*.hs files)

opacityTest :: TestTree
opacityTest = goldenDiagramTest "Opacity" Opacity.diagram

shearTest :: TestTree
shearTest = goldenDiagramTest "Shear" Shear.diagram

negStrutTest :: TestTree
negStrutTest = goldenDiagramTest "NegStrut" NegStrut.diagram

attrTest :: TestTree
attrTest = goldenDiagramTest "AttrTest" AttrTest.diagram
