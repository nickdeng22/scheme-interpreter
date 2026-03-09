(define (caar x) (car (car x)))
(define (cadr x) (car (cdr x)))
(define (cadar x) (car (cdr (car x))))
(define (cdar x) (cdr (car x)))
(define (cddr x) (cdr (cdr x)))

;; Problem 13
;; Returns a list of two-element lists
(define (enumerate s)
  ; BEGIN PROBLEM 13
  (define (helper s index)
    (if (null? s)
      nil
      (cons (list index (car s))
        (helper (cdr s) (+ index 1)))))
  (helper s 0)
  ; END PROBLEM 13
  )


;; Problem 14

;; Return the value for a key in a dictionary list
(define (get dict key)
  ; BEGIN PROBLEM 14
  (if (null? dict)
    #f
    (if (eq? (car (car dict)) key)
      (cadr (car dict))
      (get (cdr dict) key)))
  ; END PROBLEM 14
  )

;; Return a dictionary list with a (key value) pair
(define (set dict key val)
  ; BEGIN PROBLEM 14
  (if (null? dict)
    (list (list key val))
    (if (eq? (car (car dict)) key)
      (cons (list key val) (cdr dict))
      (cons (car dict) (set (cdr dict) key val))))
  ; END PROBLEM 14
  )

;; Problem 15

;; implement solution-code
(define (solution-code problem solution)
  ; BEGIN PROBLEM 15
  (define (replace expr)
    (if (pair? expr)
      (cons (replace (car expr))
        (replace (cdr expr)))
      (if (eq? expr '_____)
        solution
        expr)))
  (replace problem)
  ; END PROBLEM 15
  )
