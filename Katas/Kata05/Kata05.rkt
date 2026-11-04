
#lang racket

(struct punto (x y) #:transparent)

(define (distancia-al-origen p)
(sqrt (+ (sqr (punto-x p)) (sqr (punto-y p)))))

(define (mas-lejano-de-dos p q)
(if (> (distancia-al-origen p) (distancia-al-origen q)) p q))

(define (mas-lejano lst)
(if (null? (cdr lst))
(car lst)
(mas-lejano-de-dos (car lst) (mas-lejano (cdr lst)))))