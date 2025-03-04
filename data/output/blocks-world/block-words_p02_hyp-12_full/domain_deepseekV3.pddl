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
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)) (ON ?x ?y)
  )
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (CLEAR ?y) (ON ?x ?y) (not (HANDEMPTY)))
    :effect (and (CLEAR ?x) (ON ?x ?y) (HANDEMPTY))
  )
)
```