module Interpreter where

import Lexer

-- valor de expressões já avaliadas
isValue :: Expr -> Bool
isValue (Num _)     = True
isValue (Boolean _) = True
isValue (Lam _ _ _) = True
isValue (Tuple es)  = all isValue es      --tupla - validação de valores 
isValue _           = False

-- substituição  [x := v] e
subst :: Expr -> Id -> Expr -> Expr
subst (Var y) x v
  | x == y    = v
  | otherwise = Var y
subst (Lam y t body) x v
  | x == y    = Lam y t body
  | otherwise = Lam y t (subst body x v)
subst (Let y e1 e2) x v
  | x == y    = Let y (subst e1 x v) e2
  | otherwise = Let y (subst e1 x v) (subst e2 x v)
subst (App e1 e2) x v     = App (subst e1 x v) (subst e2 x v)
subst (Sum e1 e2) x v     = Sum (subst e1 x v) (subst e2 x v)
subst (Sub e1 e2) x v     = Sub (subst e1 x v) (subst e2 x v)
subst (Mult e1 e2) x v    = Mult (subst e1 x v) (subst e2 x v)
subst (And e1 e2) x v     = And (subst e1 x v) (subst e2 x v)
subst (Or e1 e2) x v      = Or (subst e1 x v) (subst e2 x v)
subst (Not e) x v         = Not (subst e x v)
subst (Equal e1 e2) x v   = Equal (subst e1 x v) (subst e2 x v)
subst (Less e1 e2) x v    = Less (subst e1 x v) (subst e2 x v)
subst (Greater e1 e2) x v = Greater (subst e1 x v) (subst e2 x v)
subst (If e1 e2 e3) x v   = If (subst e1 x v) (subst e2 x v) (subst e3 x v)
subst (Tuple es) x v      = Tuple (map (\e -> subst e x v) es)   -- tupla
subst (Proj e i) x v      = Proj (subst e x v) i                 -- tupla
subst e _ _ = e

-- avaliando operador esquerda p/ direita
binStep :: (Expr -> Expr -> Expr) -> (Expr -> Expr -> Maybe Expr) -> Expr -> Expr -> Expr
binStep cons op e1 e2
  | not (isValue e1) = cons (step e1) e2
  | not (isValue e2) = cons e1 (step e2)
  | otherwise = case op e1 e2 of
                  Just r  -> r
                  Nothing -> error "Erro de execução: operandos inválidos"

intOp :: (Int -> Int -> Int) -> Expr -> Expr -> Maybe Expr
intOp f (Num a) (Num b) = Just (Num (f a b))
intOp _ _ _ = Nothing

cmpOp :: (Int -> Int -> Bool) -> Expr -> Expr -> Maybe Expr
cmpOp f (Num a) (Num b) = Just (Boolean (f a b))
cmpOp _ _ _ = Nothing

step :: Expr -> Expr
step (Sum e1 e2)     = binStep Sum     (intOp (+)) e1 e2
step (Sub e1 e2)     = binStep Sub     (intOp (-)) e1 e2
step (Mult e1 e2)    = binStep Mult    (intOp (*)) e1 e2
step (Equal e1 e2)   = binStep Equal   (cmpOp (==)) e1 e2
step (Less e1 e2)    = binStep Less    (cmpOp (<))  e1 e2
step (Greater e1 e2) = binStep Greater (cmpOp (>))  e1 e2

-- && e || com curto-circuito
step (And (Boolean False) _) = Boolean False
step (And (Boolean True) e2) = e2
step (And e1 e2)             = And (step e1) e2
step (Or (Boolean True) _)   = Boolean True
step (Or (Boolean False) e2) = e2
step (Or e1 e2)              = Or (step e1) e2
step (Not (Boolean b))       = Boolean (not b)
step (Not e)                 = Not (step e)

step (If (Boolean True) e2 _)  = e2
step (If (Boolean False) _ e3) = e3
step (If e1 e2 e3)             = If (step e1) e2 e3

-- chamada por valor
step (App e1 e2)
  | not (isValue e1) = App (step e1) e2          -- E-App1
  | not (isValue e2) = App e1 (step e2)          -- E-App2
  | otherwise = case e1 of
      Lam x _ body -> subst body x e2            -- E-AppAbs
      _            -> error "Erro de execução: aplicação de não-função"

step (Let x e1 e2)
  | isValue e1 = subst e2 x e1                   -- E-LetV
  | otherwise  = Let x (step e1) e2              -- E-Let

-- TUPLAS
-- aqui avalia o 1° elemento que ainda não é valor (esquerda -> direita)
step (Tuple es) = Tuple (stepFirst es)
  where
    stepFirst [] = []
    stepFirst (e:rest)
      | isValue e = e : stepFirst rest
      | otherwise = step e : rest

-- E-ProjTuple: (v1, ..., vn).i  -->  vi
-- E-Proj:      e --> e'   implica   e.i --> e'.i
step (Proj e i)
  | isValue e = case e of
                  Tuple vs -> vs !! (i - 1)
                  _        -> error "Erro de execução: projeção em não-tupla"
  | otherwise = Proj (step e) i

step e = e

-- avaliação completa, dá passos até chegar em um valor
eval :: Expr -> Expr
eval e
  | isValue e = e
  | otherwise = let e' = step e
                in if e' == e then e else eval e'

-- lista com todos os passos 
execute :: Expr -> [Expr]
execute e
  | isValue e     = [e]
  | step e == e   = [e]
  | otherwise     = e : execute (step e)
