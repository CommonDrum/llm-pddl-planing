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
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (not (CLEAR ?x)) (not (HANDEMPTY)) (CLEAR ?y))
  )
  (:action STACK
    :parameters (?x ?y - block)
    :precondition (and (CLEAR ?y) (not (HANDEMPTY)))
    :effect (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY) (not (CLEAR ?y)))
  )
  (:action PICK-UP
    :parameters (?x - block)
    :precondition (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
  (:action PUT-DOWN
    :parameters (?x - block)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY)))
  )
)
```