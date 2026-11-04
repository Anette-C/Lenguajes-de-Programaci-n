#lang racket
(struct punto (x y) #:transparent)
(define (distancia p q)
(sqrt (+ (sqr (- (punto-x p) (punto-x q)))
(sqr (- (punto-y p) (punto-y q))))))