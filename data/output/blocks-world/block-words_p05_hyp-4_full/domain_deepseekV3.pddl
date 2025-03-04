```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (CLEAR ?x - block)
    (ONTABLE ?x - block)
    (ON ?x ?y - block)
    (HANDEMPTY)
    (HOLDING ?x - block)
  )
  (:action pick-up
    :parameters (?x - block)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ONTABLE ?x)) (not (HANDEMPTY)) (HOLDING ?x))
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (HOLDING ?x)
    :effect (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY) (not (HOLDING ?x)))
  )
  (:action stack
    :parameters (?x ?y - block)
    :precondition (and (HOLDING ?x) (CLEAR ?y))
    :effect (and (not (HOLDING ?x)) (not (CLEAR ?y)) (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
  )
  (:action unstack
    :parameters (?x ?y - block)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (HOLDING ?x) (CLEAR ?y) (not (ON ?x ?y)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
)
```