{
module Parser where
import Lexer
}

%name parser
%tokentype { Token }
%error { parseError }

%token
    num     { TokNum $$ }
    var     { TokVar $$ }
    true    { TokTrue }
    false   { TokFalse }
    '+'     { TokSum }
    '-'     { TokSub }
    '*'     { TokMult }
    '&&'    { TokAnd }
    '||'    { TokOr }
    not     { TokNot }
    '=='    { TokEq }
    '<'     { TokLt }
    '>'     { TokGt }
    if      { TokIf }
    then    { TokThen }
    else    { TokElse }
    let     { TokLet }
    in      { TokIn }
    '='     { TokAssign }
    lam     { TokLam }
    '->'    { TokArrow }
    ':'     { TokColon }
    Int     { TokTInt }
    Bool    { TokTBool }
    '('     { TokOpenPar }
    ')'     { TokClosePar }
    ','     { TokComma }
    '.'     { TokDot }
    fst     { TokFst }
    snd     { TokSnd }

%%


Exp : lam var ':' AType '->' Exp     { Lam $2 $4 $6 }
    | if Exp then Exp else Exp       { If $2 $4 $6 }
    | let var '=' Exp in Exp         { Let $2 $4 $6 }
    | OrExp                          { $1 }

OrExp : OrExp '||' AndExp            { Or $1 $3 }
      | AndExp                       { $1 }

AndExp : AndExp '&&' CmpExp          { And $1 $3 }
       | CmpExp                      { $1 }

CmpExp : AddExp '==' AddExp          { Equal $1 $3 }
       | AddExp '<'  AddExp          { Less $1 $3 }
       | AddExp '>'  AddExp          { Greater $1 $3 }
       | AddExp                      { $1 }

AddExp : AddExp '+' MulExp           { Sum $1 $3 }
       | AddExp '-' MulExp           { Sub $1 $3 }
       | MulExp                      { $1 }

MulExp : MulExp '*' UnExp            { Mult $1 $3 }
       | UnExp                       { $1 }

-- operadores prefixos
UnExp : not UnExp                    { Not $2 }
      | fst UnExp                    { Proj $2 1 }   -- fst t == t.1
      | snd UnExp                    { Proj $2 2 }   -- snd t == t.2
      | AppExp                       { $1 }

AppExp : AppExp PostExp              { App $1 $2 }
       | PostExp                     { $1 }

-- *projecao de tupla  t.1  t.2  t.1.2 ...   
PostExp : PostExp '.' num            { Proj $1 $3 }
        | Atom                       { $1 }

Atom : num                           { Num $1 }
     | true                          { Boolean True }
     | false                         { Boolean False }
     | var                           { Var $1 }
     | '(' Exp ')'                   { $2 }
     | '(' Exp ',' ExpList ')'       { Tuple ($2 : $4) }   -- tupla

-- lista de expressoes separadas por virgula (resto da tupla)
ExpList : Exp                        { [$1] }
        | Exp ',' ExpList            { $1 : $3 }

-- tipo "atomico": pode aparecer logo apos ':' no lambda
AType : Int                          { TInt }
      | Bool                         { TBool }
      | '(' Type ')'                 { $2 }
      | '(' Type ',' TypeList ')'    { TTuple ($2 : $4) }  -- tipo tupla

Type : AType                         { $1 }
     | AType '->' Type               { TFun $1 $3 }

TypeList : Type                      { [$1] }
         | Type ',' TypeList         { $1 : $3 }

{
parseError :: [Token] -> a
parseError []    = error "Erro sintatico: fim inesperado da entrada"
parseError (t:_) = error ("Erro sintatico perto de " ++ show t)
}
