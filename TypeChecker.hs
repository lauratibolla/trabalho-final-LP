module TypeChecker where

import Lexer

type Ctx = [(Id, Ty)]

lookupType :: Id -> Ctx -> Either String Ty
lookupType x ctx = case lookup x ctx of
  Just t  -> Right t
  Nothing -> Left $ "Variável não declarada " ++ x

-- auxiliares para operadores binários
binInt :: Ctx -> Expr -> Expr -> Ty -> String -> Either String Ty
binInt ctx e1 e2 tRes msg = do
  t1 <- inferType ctx e1
  t2 <- inferType ctx e2
  if t1 == TInt && t2 == TInt then Right tRes else Left msg

binBool :: Ctx -> Expr -> Expr -> String -> Either String Ty
binBool ctx e1 e2 msg = do
  t1 <- inferType ctx e1
  t2 <- inferType ctx e2
  if t1 == TBool && t2 == TBool then Right TBool else Left msg

inferType :: Ctx -> Expr -> Either String Ty
inferType _ (Num _)     = Right TInt
inferType _ (Boolean _) = Right TBool
inferType ctx (Var x)   = lookupType x ctx

inferType ctx (Lam x tArg body) = do
  tBody <- inferType ((x, tArg) : ctx) body
  return (TFun tArg tBody)

inferType ctx (App e1 e2) = do
  tFun <- inferType ctx e1
  tArg <- inferType ctx e2
  case tFun of
    TFun tIn tOut
      | tIn == tArg -> Right tOut
      | otherwise   -> Left $ "Tipo de argumento incorreto. Esperado: "
                              ++ show tIn ++ " Recebido: " ++ show tArg
    _ -> Left "Erro: Tentativa de aplicar algo que não é função."

inferType ctx (Sum e1 e2)     = binInt ctx e1 e2 TInt  "Erro: Soma exige dois inteiros"
inferType ctx (Sub e1 e2)     = binInt ctx e1 e2 TInt  "Erro: Subtração exige dois inteiros"
inferType ctx (Mult e1 e2)    = binInt ctx e1 e2 TInt  "Erro: Multiplicação exige dois inteiros"
inferType ctx (Equal e1 e2)   = binInt ctx e1 e2 TBool "Erro: Comparação exige dois inteiros"
inferType ctx (Less e1 e2)    = binInt ctx e1 e2 TBool "Erro: Comparação exige dois inteiros"
inferType ctx (Greater e1 e2) = binInt ctx e1 e2 TBool "Erro: Comparação exige dois inteiros"
inferType ctx (And e1 e2)     = binBool ctx e1 e2 "Erro: && exige dois booleanos"
inferType ctx (Or e1 e2)      = binBool ctx e1 e2 "Erro: || exige dois booleanos"
inferType ctx (Not e) = do
  t <- inferType ctx e
  if t == TBool then Right TBool else Left "Erro: not exige um booleano"

inferType ctx (If e1 e2 e3) = do
  tCond <- inferType ctx e1
  tThen <- inferType ctx e2
  tElse <- inferType ctx e3
  if tCond /= TBool
    then Left "Erro: a condição do 'if' deve ser Booleana"
    else if tThen /= tElse
           then Left "Erro: Ramos do 'if' devem ter o mesmo tipo"
           else Right tThen

inferType ctx (Let x e1 e2) = do
  t1 <- inferType ctx e1
  inferType ((x, t1) : ctx) e2

-- TUPLAS
-- Regra T-Tuple:   Γ ⊢ ei : Ti  (para todo i)
--                  ------------------------------------
--                  Γ ⊢ (e1, ..., en) : (T1, ..., Tn)
inferType ctx (Tuple es) = do
  ts <- mapM (inferType ctx) es
  return (TTuple ts)

-- Regra T-Proj:    Γ ⊢ e : (T1, ..., Tn)     1 <= i <= n
--                  ------------------------------------
--                  Γ ⊢ e.i : Ti
inferType ctx (Proj e i) = do
  t <- inferType ctx e
  case t of
    TTuple ts
      | i >= 1 && i <= length ts -> Right (ts !! (i - 1))
      | otherwise -> Left $ "Erro: projeção ." ++ show i
                            ++ " fora dos limites de uma tupla de "
                            ++ show (length ts) ++ " elementos"
    _ -> Left "Erro: projeção aplicada a algo que não é tupla"

typecheck :: Expr -> Expr
typecheck e = case inferType [] e of
                Right _  -> e
                Left err -> error ("Type error: " ++ err)
