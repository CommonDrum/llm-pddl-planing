```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x - block)
    (ONTABLE ?x - block)
    (ON ?x ?y - block)
    (HOLDING ?x - block)
  )
  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ONTABLE ?x)) (not (HANDEMPTY)) (HOLDING ?x))
  )
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (HOLDING ?x) (CLEAR ?y))
    :effect (and (not (HOLDING ?x)) (not (CLEAR ?y)) (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
  )
)
```