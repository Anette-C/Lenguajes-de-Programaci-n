#lang racket

#|
   TAREA 1. Extender el lenguaje LET

   Nombre: Anette Cazares Suarez

   Aquí va la prosa de las secciones 1, 2 y 4 de cada constructo, en el
   orden del enunciado. Solo aparecen las secciones que te toca escribir: las
   demás vienen dadas en el enunciado. La sección 3 es el código: tus struct
   en ast.rkt y tus cláusulas en interp.rkt y en desugar.rkt, en los lugares
   marcados.

   not
   ---
   4. Contraste

      Expresión                   Especificación         Implementación
      --------------------------  ---------------------  ---------------------
      not(zero?(0))               (boolval #f)           (boolval #f)
      not(not(false))             (boolval #f)           (boolval #f)
      not(5)                      error, ninguna regla   error: val->bool
                                  aplica (5 ∉ Bool)      recibió (intval 5)

      Coinciden en los tres casos. En el de borde, not(5), la especificación
      no tiene regla para un valor que no es booleano, y la implementación
      falla en val->bool, así que los dos dan error.


   and
   ---
   4. Contraste

       Expresión                   Especificación         Implementación
      --------------------------  ---------------------  ---------------------
      and(true, true)             (boolval #t)           (boolval #t)
      and(true, false)            (boolval #f)           (boolval #f)
      and(5, true)                error, ninguna regla   error: val->bool
                                  aplica (5 ∉ Bool)      recibió (intval 5)

     Coinciden en los tres. En el de borde, and(5, true) se reescribe a if 5 
     then true else false; ni [if-v] ni [if-f] aplican porque 5 no es booleano,
     y la implementación falla en val->bool.   

   or
   --
   1. Propuesta informal: Evalúa e1; si es verdadero, el resultado es
      verdadero y e2 no se evalúa. Si e1 es falso, evalúa e2 y el
      resultado es su valor, que tiene que ser un booleano.

   2. Especificación formal:       Expression ::= or(Expression, Expression)         (or-exp e1 e2)

               (value-of e1 ρ) = #t
      ------------------------------------------  [or-v]
         (value-of (or-exp e1 e2) ρ) = #t


        (value-of e1 ρ) = #f    (value-of e2 ρ) = v2    v2 ∈ Bool
      -------------------------------------------------------------  [or-f]
                 (value-of (or-exp e1 e2) ρ) = v2

   4. Contraste: 
      Expresión                   Especificación         Implementación
      --------------------------  ---------------------  ---------------------
      or(true, true)             (boolval #t)           (boolval #t)
      or(false, true)            (boolval #t)           (boolval #t)
      or(true, car(emptylist))   (boolval #t)           (boolval #t)

      Coinciden en los tres. El de borde, or(true, car(emptylist)), muestra
      que e2 no se evalúa: [or-v] no tiene premisa sobre e2, y la
      implementación devuelve #t sin llegar al car que fallaría.


   xor
   ---
   1. Propuesta informal: Es verdadera cuando exactamente uno de
      e1 y e2 es verdadero. Evalúa e1; si es verdadero, el resultado es
      la negación de e2, y si es falso, el resultado es e2.

   2. Especificación formal: 
   Expression ::= xor(Expression, Expression)        (xor-exp e1 e2)

      xor(e1, e2)  ⇝  if e1 then not(e2) else e2        [xor]

   4. Contraste
      Expresión                   Especificación         Implementación
      --------------------------  ---------------------  ---------------------
      xor(true, true)             (boolval #f)           (boolval #f)
      xor(true, false)            (boolval #t)           (boolval #t)
      xor(5, true)                error, ninguna regla     error: val->bool
                                  aplica (5 ∉ Bool)      recibió (intval 5)

      Coinciden en los tres. En el de borde, xor(5, true) se reescribe a
      if 5 then not(true) else true; ni [if-v] ni [if-f] aplican porque 5 no
      es booleano, y la implementación falla en val->bool. Ojo: xor(false, 5)
      da 5 en las dos partes, que no es booleano. Coinciden, pero contradicen
      la propuesta informal; tendría que cambiar la regla [xor] (y con ella
      el código) para exigir que e2 sea booleano, por ejemplo traduciendo a
      if e1 then not(e2) else not(not(e2)).


   cond
   ----
   2. Especificación formal: 
   cond end  ⇝  car(emptylist)  [cond-vacio]

   4. Contraste
      Expresión                                                     Especificación     Implementación
    --------------------------------------------------------      ----------------   ---------------------
    let x=3 in cond zero?(x) ==> 100 zero?(-(x,3)) ==>200 end       (intval 200)      (intval 200)
    cond zero?(0) ==> 1 zero?(0) ==> 2 end                           (intval 1)        (intval 1)
    cond end                                                        error             error: car: contract violation

      Coinciden en los tres. En el segundo, por [cond] e [if-v] vale 1 y la
      segunda rama no se evalúa. En el de borde, cond end se reescribe por
      [cond-vacio] a car(emptylist), y no hay regla [car] para ⟨⟩, así que
      las dos partes dan error: si ninguna prueba es verdadera, no hay valor
      que dar.

   list
   ----
   4. Contraste
      Expresión                                               Especificación                                          Implementación
      --------------------------             ----------------------------------------------        -------------------------------------------------
      let x= 4 in list(x, -(x,1), -(x,3))      (listval (list (intval 4) (intval 3) (intval 1)))     (listval (list (intval 4) (intval 3) (intval 1)))
      list()                                  (listval '())                                           (listval '())
      list(true,1)                            (listval (list (boolval #t) (intval 1)))                 (listval (list (boolval #t) (intval 1)))

      Coinciden en los tres. En el de borde, list() se reescribe directo a
      emptylist por [list-vacía] y vale ⟨⟩. El tercero muestra que list no
      exige que los elementos sean del mismo tipo, igual que cons.

   unpack
   ------
   2. Especificación formal:
         Expression ::= unpack {Identifier}* = Expression in Expression
                                                   (unpack-exp (x1 ... xn) e1 e2)

       ⟨v1, ..., vn⟩ abrevia v1 :: ... :: vn :: ⟨⟩, la lista de n elementos.      
      error: la evaluación se detiene sin producir un valor.                                              

               (value-of e1 ρ) = ⟨v1, ..., vn⟩
      ------------------------------------------------------------------  [unpack]
        (value-of (unpack-exp (x1 ... xn) e1 e2) ρ)
            = (value-of e2 [xn=vn]...[x1=v1]ρ)


          (value-of e1 ρ) = ⟨v1, ..., vm⟩        m ≠ n
      ------------------------------------------------------------------  [unpack-error]
        (value-of (unpack-exp (x1 ... xn) e1 e2) ρ) = error

  
   4. Contraste
      Expresión                                                    Especificación                                                      Implementación
      --------------------------                   ----------------------------------------------                 -------------------------------------------------
    let u=7 in unpack x y = list(u,3) in -(x,y)      (intval 4)                                                (intval 4)
    unpack x y = list(1) in x                        [unpack-error] (m = 1 ≠ n = 2)                            error: unpack: Esperaba 2 valores pero la lista tiene 1
    unpack = emptylist in 5                          (intval 5)                                                (intval 5)

      Coinciden en los tres. En el segundo, list(1) vale ⟨1⟩ (m = 1) y hay
      dos nombres (n = 2), así que aplica [unpack-error] y el código falla en
      la revisión de longitudes. En el de borde, sin nombres (n = 0) contra
      ⟨⟩, aplica [unpack]: ρ queda igual y el cuerpo vale 5.

|#

(require "ast.rkt"
         "env.rkt"
         "vals.rkt")

(provide
 (contract-out
  [value-of (-> expression? env?
                expval?)]))

;; Intérprete del lenguaje LET
(define (value-of e ρ)
  (match e
    [(const-exp n)    (intval n)]
    [(var-exp x)      (apply-env ρ x)]
    [(diff-exp e1 e2)
     (define v1 (value-of e1 ρ))
     (define v2 (value-of e2 ρ))
     (intval (- (val->int v1)
                (val->int v2)))]
    [(zero?-exp e1)
     (define v1 (value-of e1 ρ))
     (boolval (zero? (val->int v1)))]
    [(if-exp e1 e2 e3)
     (define v1 (value-of e1 ρ))
     (if (val->bool v1)
         (value-of e2 ρ)
         (value-of e3 ρ))]
    [(let-exp x e1 e2)
     (define v1 (value-of e1 ρ))
     (define ρ* (extend-env x v1 ρ))
     (value-of e2 ρ*)]

    ;; La aritmética que va en el núcleo: minus, mul y quotient
    [(minus-exp e1)
     (define v1 (value-of e1 ρ))
     (intval (- (val->int v1)))]
    [(mul-exp e1 e2)
     (define v1 (value-of e1 ρ))
     (define v2 (value-of e2 ρ))
     (intval (* (val->int v1)
                (val->int v2)))]
    [(quotient-exp e1 e2)
     (define v1 (value-of e1 ρ))
     (define v2 (value-of e2 ρ))
     (intval (quotient (val->int v1)
                       (val->int v2)))]

    ;; Los booleanos que van en el núcleo: equal? y less?
    [(equal?-exp e1 e2)
     (define v1 (value-of e1 ρ))
     (define v2 (value-of e2 ρ))
     (boolval (equal? v1 v2))]
    [(less?-exp e1 e2)
     (define v1 (value-of e1 ρ))
     (define v2 (value-of e2 ρ))
     (boolval (val<? v1 v2))]

    ;; Las listas
    [(emptylist-exp)
     (listval '())]
    [(cons-exp e1 e2)
     (define v1 (value-of e1 ρ))
     (define v2 (value-of e2 ρ))
     (listval (cons v1 (val->list v2)))]
    [(car-exp e1)
     (define v1 (value-of e1 ρ))
     (car (val->list v1))]
    [(cdr-exp e1)
     (define v1 (value-of e1 ρ))
     (listval (cdr (val->list v1)))]
    [(null?-exp e1)
     (define v1 (value-of e1 ρ))
     (boolval (null? (val->list v1)))]

    ;; --- AQUÍ van tus cláusulas del núcleo: not-exp y unpack-exp ---
    [(not-exp e1)
     (define v1 (value-of e1 ρ))
     (boolval (not (val->bool v1)))]

    [(unpack-exp xs e1 e2)
     (define v1 (value-of e1 ρ))
     (define vs (val->list v1))
     (unless (= (length xs) (length vs))
       (error 'unpack "Esperaba ~a valores pero la lista tiene ~a"
              (length xs) (length vs)))
     (define ρ* (extend-env-multiple xs vs ρ))
     (value-of e2 ρ*)]

    ;; La tarea, lo que viene hecho en el núcleo: or
    [(or-exp e1 e2)
     (define v1 (value-of e1 ρ))
     (if (val->bool v1)
         (boolval #t)
         (boolval (val->bool (value-of e2 ρ))))]))

;; Si una cláusula necesita una función auxiliar, va aquí abajo, con nombre
;; propio, y no escondida dentro de la cláusula.
;; --- AQUÍ van tus auxiliares, cada una con nombre propio ---
(define(extend-env-multiple xs vs ρ)
  (if (null? xs)
      ρ
      (extend-env-multiple (cdr xs) (cdr vs) (extend-env (car xs) (car vs) ρ))))

;; El orden de los valores expresados: false es menor que todo lo demás,
;; true es mayor que todo lo demás, y entre números es el < de siempre.
;; Es estricto: ningún valor es menor que sí mismo.
(define (val<? v1 v2)
  (match (list v1 v2)
    [(list (boolval #f) (boolval #f)) #f]
    [(list (boolval #f) _)            #t]
    [(list (boolval #t) _)            #f]
    [(list _            (boolval #f)) #f]
    [(list _            (boolval #t)) #t]
    [(list (intval n1)  (intval n2))  (< n1 n2)]))
