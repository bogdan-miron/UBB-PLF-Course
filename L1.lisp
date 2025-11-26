; 8.
; a) Write a function to return the difference of two sets.
(defun is-in (lst el)
    (cond
        ((null lst) nil)  ; if list is empty, element not found
        ((= (car lst) el) T) ; if first element equals el, we have found it
        (T (is-in (cdr lst) el)) ; otherwise, check rest of the list
    )
)
; L\K
(defun differenceSet (s1 s2)
    (cond
         ((null s1) nil)  ; if s1 empty, done
         ((not (is-in s2 (car s1))) (cons (car s1) (differenceSet (cdr s1) s2))) ; if first elem not in s2, keept it, continue, else skip it and continue
         (T (differenceSet (cdr s1) s2))
    )
)
(print (differenceSet '(1 2 3 4 5) '(2 3 4 5 6 7)))


; b) Write a function to reverse a list with its all sublists, on all levels.
(defun app (l1 l2)
    (if (null l1) 
        l2  ; if l1 empty, return l2
        (cons (car l1) (app (cdr l1) l2)) ; else add first of l1, and continue
    )
)
(defun rev (lst)
    (cond
        ((null lst) nil) ; empty list
        ((listp (car lst)) (app (rev (cdr lst)) (list (rev (car lst))))) ; if first is a list, reverse it
        (T (app (rev (cdr lst)) (list (car lst)))) ; else just reverse order
    )
)
(print (rev '(1 2 (3 (4 5) (6 7)) 8 (9 10 11))))


; c) Write a function to return the list of the first elements of all list elements of a given list with an odd
; number of elements at superficial level. Example:

(defun len (lst)
    (if (null lst) 
        0
        (+ 1 (len (cdr lst)))
    )
)
(defun is-odd (lst)
    (= (mod (len lst) 2) 1)
)
(print (is-odd '(1 2 3)))

(defun get-first (lst)
    (cond
        ((atom lst) nil) ; if not a list, skip
        ((is-odd lst) (cons (car lst) (apply 'append (mapcar 'get-first (cdr lst))))) ; if odd length, take first 
        (T (apply 'append (mapcar 'get-first (cdr lst))))
     )
)
(print (get-first '(1 2 (3 (4 5) (6 7)) 8 (9 10 11))))
    
; d) Write a function to return the sum of all numerical atoms in a list at superficial level.
(defun sum-sup (lst)
    (cond
        ((numberp lst) lst) ; if it is a number, return it
        ((atom lst) 0) ; if it is not a number or list, return 0
        ((listp lst) (apply '+ (mapcar 'sum-sup lst))) ; if list, sum all elements 
    )
)
(print (sum-sup '(1 2 (3 (4 5) (6 7)) 8 (9 10))))