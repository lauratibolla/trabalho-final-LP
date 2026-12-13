module Lexer where

import Data.Char (isDigit, isSpace, isAlpha, isAlphaNum)

type Id = String

-- tokens - análise léxica
data Token = TokNum Int
           | TokTrue
           | TokFalse
           | TokVar Id
           -- aritméticos
           | TokSum
           | TokSub
           | TokMult
           -- booleanos
           | TokAnd
           | TokOr
           | TokNot
           -- relacionais
           | TokEq
           | TokLt
           | TokGt
           -- if / let / lambda
           | TokIf
           | TokThen
           | TokElse
           | TokLet
           | TokIn
           | TokAssign      -- =
           | TokLam         -- \
           | TokArrow       -- ->
           | TokColon       -- :
           | TokTInt        -- Int
           | TokTBool       -- Bool
           | TokOpenPar
           | TokClosePar
           -- tuplas
           | TokComma       -- ,   separa os elementos da tupla
           | TokDot         -- .   projeção  t.1, t.2, ...
           | TokFst         -- fst (açúcar para t.1)
           | TokSnd         -- snd (açúcar para t.2)
           deriving (Show, Eq)

-- árvore de sintaxe abstrata
data Expr = Num Int
          | Boolean Bool
          | Sum Expr Expr
          | Sub Expr Expr
          | Mult Expr Expr
          | And Expr Expr
          | Or Expr Expr
          | Not Expr
          | Equal Expr Expr
          | Less Expr Expr
          | Greater Expr Expr
          | If Expr Expr Expr
          | Var Id
          | Lam Id Ty Expr
          | App Expr Expr
          | Let Id Expr Expr
          -- tuplas
          | Tuple [Expr]        -- (e1, e2, ..., en)
          | Proj Expr Int       -- e.i  (índice começa em 1)
          deriving (Show, Eq)

data Ty = TInt
        | TBool
        | TFun Ty Ty
        | TTuple [Ty]           -- tupala
        deriving (Show, Eq)

lexer :: String -> [Token]
lexer [] = []
lexer ('-':'-':cs) = lexer (dropWhile (/= '\n') cs)   -- comentário de linha
lexer ('-':'>':cs) = TokArrow : lexer cs
lexer ('=':'=':cs) = TokEq    : lexer cs
lexer ('&':'&':cs) = TokAnd   : lexer cs
lexer ('|':'|':cs) = TokOr    : lexer cs
lexer ('+':cs)  = TokSum      : lexer cs
lexer ('-':cs)  = TokSub      : lexer cs
lexer ('*':cs)  = TokMult     : lexer cs
lexer ('<':cs)  = TokLt       : lexer cs
lexer ('>':cs)  = TokGt       : lexer cs
lexer ('=':cs)  = TokAssign   : lexer cs
lexer ('\\':cs) = TokLam      : lexer cs
lexer (':':cs)  = TokColon    : lexer cs
lexer ('(':cs)  = TokOpenPar  : lexer cs
lexer (')':cs)  = TokClosePar : lexer cs
lexer (',':cs)  = TokComma    : lexer cs   -- tupla
lexer ('.':cs)  = TokDot      : lexer cs   -- tupla
lexer (c:cs)
  | isSpace c = lexer cs
  | isDigit c = lexNum (c:cs)
  | isAlpha c = lexKw (c:cs)
  | otherwise = error ("Erro lexico: caracter invalido '" ++ [c] ++ "'")

lexNum :: String -> [Token]
lexNum cs = case span isDigit cs of
              (numStr, rest) -> TokNum (read numStr) : lexer rest

-- identificadores e palavras reservadas
lexKw :: String -> [Token]
lexKw cs = case span (\c -> isAlphaNum c || c == '_') cs of
  ("true",  rest) -> TokTrue  : lexer rest
  ("false", rest) -> TokFalse : lexer rest
  ("if",    rest) -> TokIf    : lexer rest
  ("then",  rest) -> TokThen  : lexer rest
  ("else",  rest) -> TokElse  : lexer rest
  ("let",   rest) -> TokLet   : lexer rest
  ("in",    rest) -> TokIn    : lexer rest
  ("not",   rest) -> TokNot   : lexer rest
  ("Int",   rest) -> TokTInt  : lexer rest
  ("Bool",  rest) -> TokTBool : lexer rest
  ("fst",   rest) -> TokFst   : lexer rest   -- tupla
  ("snd",   rest) -> TokSnd   : lexer rest   -- tupla
  (var,     rest) -> TokVar var : lexer rest
