#lang racket
;; Bloques 3 y 4: programas con letrec, ya traducidos por desugar.rkt.
;; Corre con: racket bloque3y4.rkt
(require "main.rkt" "vals.rkt")

(define (probar nombre esperado programa)
  (define valor
    (with-handlers ([exn:fail? (λ (e) (string-append "ERROR: " (exn-message e)))])
      (expval->string (run programa))))
  (printf "~a: ~a (esperado ~a)\n" nombre valor esperado))

;; Bloque 3
(probar "suma" 21 "
letrec suma(n) = if zero?(n) then 0 else +(n, (suma -(n, 1)))
in (suma 6)")

(probar "fib" 13 "
letrec fib(n) = if less?(n, 2)
                then n
                else +((fib -(n, 1)), (fib -(n, 2)))
in +((fib 5), (fib 6))")

(probar "largo" 3 "
letrec largo(l) = if null?(l) then 0 else +(1, (largo cdr(l)))
in (largo list(7, 8, 9))")

;; Bloque 4
(probar "g en el cuerpo del proc" 16 "
let g = 10
in letrec suma(n) = if zero?(n) then g else +(n, (suma -(n, 1)))
   in (suma 3)")

(probar "g en el cuerpo del letrec" 16 "
let g = 10
in letrec suma(n) = if zero?(n) then 0 else +(n, (suma -(n, 1)))
   in +((suma 3), g)")

;; Bloque 4, la regla con nombre fijo g, traducida a mano: falla
(probar "primer programa con g fijo" 16 "
let g = 10
in let suma = let hazsuma = proc (g)
                              proc (n)
                                let suma = (g g)
                                in if zero?(n) then g else +(n, (suma -(n, 1)))
              in (hazsuma hazsuma)
   in (suma 3)")

;; Caso extra: el parámetro se llama igual que el procedimiento
(probar "letrec f(f)" 6 "letrec f(f) = *(f, 2) in (f 3)")
