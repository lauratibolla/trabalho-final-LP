module Main where

import System.Environment (getArgs)
import System.IO
import Lexer
import Parser
import TypeChecker
import Interpreter

-- printa valores e tipos
showExpr :: Expr -> String
showExpr (Num n)         = show n
showExpr (Boolean True)  = "true"
showExpr (Boolean False) = "false"
showExpr (Tuple es)      = "(" ++ commaSep (map showExpr es) ++ ")"
showExpr (Lam x t b)     = "\\" ++ x ++ " : " ++ showTy t ++ " -> " ++ showExpr b
showExpr e               = show e

showTy :: Ty -> String
showTy TInt        = "Int"
showTy TBool       = "Bool"
showTy (TFun a b)  = "(" ++ showTy a ++ " -> " ++ showTy b ++ ")"
showTy (TTuple ts) = "(" ++ commaSep (map showTy ts) ++ ")"

commaSep :: [String] -> String
commaSep []     = ""
commaSep [x]    = x
commaSep (x:xs) = x ++ ", " ++ commaSep xs

main :: IO ()
main = do
  mapM_ (`hSetEncoding` utf8) [stdin, stdout, stderr]
  args <- getArgs
  src  <- getContents
  let ast = typecheck (parser (lexer src))
      ty  = either error id (inferType [] ast)
  if "--passos" `elem` args
    then mapM_ (putStrLn . ("--> " ++) . show) (execute ast)
    else return ()
  putStrLn (showExpr (eval ast) ++ " : " ++ showTy ty)
