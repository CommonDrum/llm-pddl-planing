```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x - block)
    (ONTABLE ?x - block)
    (ON ?x ?y - block)
  )
  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (CLEAR ?y) (not (HANDEMPTY)))
    :effect (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY) (not (CLEAR ?y)))
  )
)
```