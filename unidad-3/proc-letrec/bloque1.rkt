#lang racket
;; Bloque 1: fib y largo traducidos a mano a autoaplicación.
;; Corre con: racket bloque1.rkt
(require "main.rkt" "vals.rkt")

(define fib "
let hazfib = proc (g)
               proc (n)
                 if less?(n, 2)
                 then n
                 else +(((g g) -(n, 1)), ((g g) -(n, 2)))
in let fib = (hazfib hazfib)
   in +((fib 5), (fib 6))")

(define largo "
let hazlargo = proc (g)
                 proc (l)
                   if null?(l)
                   then 0
                   else +(1, ((g g) cdr(l)))
in let largo = (hazlargo hazlargo)
   in (largo list(7, 8, 9))")

(displayln (expval->string (run fib)))    ; 13
(displayln (expval->string (run largo)))  ; 3
