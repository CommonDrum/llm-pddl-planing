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
    :effect (and (not (CLEAR ?x)) (not (ONTABLE ?x)) (not (HANDEMPTY)) (HOLDING ?x))
  )
  (:action PUT-DOWN
    :parameters (?x - block)
    :precondition (HOLDING ?x)
    :effect (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY) (not (HOLDING ?x)))
  )
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (HOLDING ?x) (CLEAR ?y))
    :effect (and (not (HOLDING ?x)) (not (CLEAR ?y)) (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
  )
  (:action UNSTACK
    :parameters (?x ?y - block)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (CLEAR ?y) (HOLDING ?x) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
)
```