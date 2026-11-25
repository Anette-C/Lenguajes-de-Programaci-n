#lang racket

;; Procedimientos con vinculación dinámica. Un procedimiento ya no es una
;; clausura: el cuerpo se evalúa en el entorno de la llamada, así que no hace
;; falta guardar el entorno de creación. apply-procedure vive en interp.rkt,
;; porque evalúa el cuerpo con value-of.

(require "ast.rkt")

(provide
 (contract-out
  ;; El parámetro y el cuerpo, sin entorno
  [struct proc ([x symbol?]
                [body expression?])]))

(struct proc (x body) #:transparent)
