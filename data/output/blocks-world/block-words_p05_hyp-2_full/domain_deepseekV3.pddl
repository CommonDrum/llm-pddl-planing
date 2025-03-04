```lisp
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (CLEAR ?x - block)
    (ONTABLE ?x - block)
    (ON ?x ?y - block)
    (HANDEMPTY)
  )
  (:action pick-up
    :parameters (?x - block)
    :precondition (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
    :effect (and (not (CLEAR ?x)) (not (ONTABLE ?x)) (not (HANDEMPTY)))
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (CLEAR ?x) (ONTABLE ?x) (HANDEMPTY))
  )
  (:action stack
    :parameters (?x ?y - block)
    :precondition (and (CLEAR ?y) (not (HANDEMPTY)))
    :effect (and (ON ?x ?y) (CLEAR ?x) (not (CLEAR ?y)) (HANDEMPTY)))
  )
  (:action unstack
    :parameters (?x ?y - block)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (CLEAR ?y) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
)
```