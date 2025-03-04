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
  (:action UNSTACK
    :parameters (?x ?y - block)
    :precondition (and (HANDEMPTY) (ON ?x ?y) (CLEAR ?x))
    :effect (and (not (HANDEMPTY)) (not (ON ?x ?y)) (CLEAR ?y) (not (CLEAR ?x)))
  )
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (not (HANDEMPTY)) (CLEAR ?y))
    :effect (and (HANDEMPTY) (ON ?x ?y) (not (CLEAR ?y)) (CLEAR ?x))
  )
  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (HANDEMPTY) (ONTABLE ?x) (CLEAR ?x))
    :effect (and (not (HANDEMPTY)) (not (ONTABLE ?x)) (not (CLEAR ?x)))
  )
  (:action PUT-DOWN
    :parameters (?x - block)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (HANDEMPTY) (ONTABLE ?x) (CLEAR ?x))
  )
)
```