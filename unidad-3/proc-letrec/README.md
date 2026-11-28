# proc-letrec

Unidad 3, ejercicios 1: `letrec` como azúcar sintáctica. Copia de
`unidad-2/tarea2/tarea2/proc-varios-azucar` (el código de `proc-02-procedimientos` con
procedimientos de varios parámetros como azúcar), con `letrec` agregado al lexer, al parser,
al AST y a `desugar.rkt`. El intérprete (`interp.rkt`) y el entorno (`env*.rkt`) no cambian.

    letrec f(x) = e1 in e2
    ⇝ let f = proc (f) proc (x) let f = (f f) in e1
      in let f = (f f)
         in e2

- `racket bloque1.rkt`: las traducciones a mano de `fib` y `largo` (13 y 3).
- `racket bloque3y4.rkt`: `suma`, `fib`, `largo` y los programas con `g` del bloque 4.
- `make test`: las pruebas que ya traía la carpeta.
