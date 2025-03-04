```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x - block)
    (ON ?x ?y - block)
    (ONTABLE ?x - block)
  )
  (:action UNSTACK
    :parameters (?x ?y - block)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (not (CLEAR ?x)) (CLEAR ?y) (not (HANDEMPTY)) (ONTABLE ?x))
  )
  (:action PUT-DOWN
    :parameters (?x - block)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (HANDEMPTY) (ONTABLE ?x))
  )
  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (not (HANDEMPTY)) (CLEAR ?y))
    :effect (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY) (not (CLEAR ?y)))
  )
)
```