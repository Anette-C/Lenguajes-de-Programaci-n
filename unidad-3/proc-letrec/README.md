# proc-letrec

Unidad 3, ejercicios 1: `letrec` como azúcar sintáctica. Copia de `proc-02-procedimientos`
con `letrec` agregado al lexer, al parser, al AST y a `desugar.rkt`. El intérprete
(`interp.rkt`), el entorno (`env*.rkt`) y las pruebas (`tests/`) no cambian. Las respuestas
de los seis bloques están en `../ejercicios1.pdf`.

    letrec f(x) = e1 in e2
    ⇝ let f = proc (f) proc (x) let f = (f f) in e1
      in let f = (f f)
         in e2

- `racket bloque1.rkt`: las traducciones a mano de `fib` y `largo` (13 y 3).
- `racket bloque3y4.rkt`: `suma`, `fib`, `largo` y los programas con `g` del bloque 4.
- `make test`: las pruebas originales de `proc-02-procedimientos` (356 tests passed).
