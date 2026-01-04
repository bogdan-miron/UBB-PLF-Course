;Inorder traversal

(defun in_order (tree)
  (cond
    ((null tree) nil)
    ((progn 
      (in_order(car (cdr tree)))
      (print (car tree))
      (in_order (car (cdr (cdr tree))))
    ))
  
  )
)

; (in_order 
  
;   '(A (B) (C (D) (E)))

; )

; Return the level of a node X in a tree. The level of the root is 0

(defun node_level (tree X lvl)
  (cond
    ((null tree) nil)
    ((equal (car tree) X) lvl)
    (t (or
      (node_level (car (cdr tree)) X (+ 1 lvl))
      (node_level (car (cdr (cdr tree))) X (+ 1 lvl))
    ))
  )
)


(print (node_level 
  
  '(A (B) (C (D) (E)))
  'D
  0

) )

; Return the level (and corresponded list of nodes) with maximum number of nodes for a tree. The level of the root element is 0
; Collect all nodes at a specific level
(defun nodes-at-level (tree target-lvl current-lvl)
  (cond
    ((null tree) nil)
    ((= current-lvl target-lvl) (list (car tree)))
    (t (append (nodes-at-level (cadr tree) target-lvl (+ 1 current-lvl))
               (nodes-at-level (caddr tree) target-lvl (+ 1 current-lvl))))
  )
)

; Find the maximum depth of the tree
(defun tree-depth (tree)
  (cond
    ((null tree) -1)
    (t (+ 1 (max (tree-depth (cadr tree))
                 (tree-depth (caddr tree)))))
  )
)

; Helper to find level with max nodes
(defun find-max-level (tree current-lvl max-depth best-lvl best-count)
  (cond
    ((> current-lvl max-depth) best-lvl)
    (t (let* ((nodes (nodes-at-level tree current-lvl 0))
              (count (length nodes)))
         (if (> count best-count)
             (find-max-level tree (+ 1 current-lvl) max-depth current-lvl count)
             (find-max-level tree (+ 1 current-lvl) max-depth best-lvl best-count))))
  )
)

(defun max-level (tree)
  (let* ((depth (tree-depth tree))
         (lvl (find-max-level tree 0 depth 0 0))
         (nodes (nodes-at-level tree lvl 0)))
    (cons lvl nodes))
)

; (print (max-level '(A (B (D) (E)) (C (F) (G)))))
; (print (max-level '(A (B) (C (D) (E)))))    

; Preorer traversal

(defun pre_order (tree)
  (cond
    ((null tree) nil)
    (t (progn
      (print (car tree))
      (pre_order (car (cdr tree)))
      (pre_order (car (cdr (cdr tree))))
    ))
  )
)

(pre_order 
  
  '(A (B) (C (D) (E)))

)

; Find the depth of a tree
(defun tree-depth (tree)
  (cond
    ((null tree) 0)
    (t (+ 1 (max (tree-depth (cadr tree))
                 (tree-depth (caddr tree)))))
  )
)

; Check if a tree is balanced
(defun is-balanced (tree)
  (cond
    ((null tree) t)  ; Empty tree is balanced
    (t (let ((left-depth (tree-depth (cadr tree)))
             (right-depth (tree-depth (caddr tree))))
         (and (<= (abs (- left-depth right-depth)) 1)
              (is-balanced (cadr tree))
              (is-balanced (caddr tree)))))
  )
)

(print (is-balanced '(A (B (D) (E)) (C (F) (G)))))

