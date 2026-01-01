(defun count-nodes-level (tree k)
  (cond
    ((null tree) 0)
    ((= k 0) 1)
    (t (apply #'+ (mapcar #'(lambda (subtree) 
                              (count-nodes-level subtree (- k 1)))
                          (cdr tree))))))
                          
                          
(print (count-nodes-level '(a (b (c)) (d) (e (f))) 1) )
(print (count-nodes-level '(a (b (c)) (d) (e (f))) 0) )
(print (count-nodes-level '(a (b (c)) (d) (e (f))) 2) )