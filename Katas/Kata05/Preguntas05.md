Pon lado a lado tu maximo del kata 03 y tu mas-lejano, en Racket, y subraya lo distinto.
Van a quedar tres trozos subrayados y todo lo demás igual. ¿Cuáles?

Esto es lo que quedaria igual

(define (maximo lst)
 (if (null? (cdr lst))
 (car lst)
(mayor-de-dos (car lst) (maximo (cdr lst)))))
 

 (define (mas-lejano lst)
(if (null? (cdr lst))
(car lst)
(mas-lejano-de-dos (car lst) (mas-lejano (cdr lst)))))

