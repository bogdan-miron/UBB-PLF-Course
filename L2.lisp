(defun convert-tree (tree)
  (if (atom tree)
      nil
      (let ((node (car tree))
            (subtrees (cdr tree)))
        (cons node 
              (cons (length subtrees)  ; number of subtrees
                    (convert-subtrees subtrees))))))

;; helper function to process all subtrees
(defun convert-subtrees (subtrees)
  (if (null subtrees)
      nil
      (append (convert-tree (car subtrees))
              (convert-subtrees (cdr subtrees)))))
              
              
(print (convert-tree '(A (B) (C (D) (E)))))

;convert-subtrees(subtrees) = {
;    []                                                          if subtrees = ()
;    convert-tree(l1) U convert-subtrees((l2, ..., ln))        if subtrees = (l1, l2, ..., ln)
;}

;convert-tree(tree) = {
;    []                                                           if tree is atom
;    [node, |subtrees|] U convert-subtrees(subtrees)            otherwise
;}

;where:
;    tree = (node, l1, l2, ..., ln)
;    subtrees = (l1, l2, ..., ln)
;    |subtrees| = n (number of subtrees)

