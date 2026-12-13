# Interpretador Lambda + Tuplas

## Compilar
    happy Parser.y
    ghc Main.hs -o lambda

## Executar
    ./lambda < exemplos/01_tupla_simples.lam
    ./lambda --passos < exemplos/04_funcao_recebe_tupla.lam   # mostra cada passo da avaliacao

## Sintaxe das tuplas
    (e1, e2, ..., en)      cria uma tupla (2 ou mais elementos)
    t.i                    projecao do i-esimo elemento (comeca em 1)
    fst t / snd t          atalhos para t.1 / t.2
    (Int, Bool)            tipo tupla, usado em lambdas:  \p : (Int, Bool) -> p.1
