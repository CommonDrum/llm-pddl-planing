```pddl
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (HANDEMPTY)
    (CLEAR ?x - block)
    (ON ?x ?y - block)
    (ONTABLE ?x - block)
  )
  (:action pick-up
    :parameters (?x - block)
    :precondition (and (HANDEMPTY) (CLEAR ?x) (ONTABLE ?x))
    :effect (and (not (HANDEMPTY)) (not (CLEAR ?x)) (not (ONTABLE ?x)))
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (HANDEMPTY) (CLEAR ?x) (ONTABLE ?x))
  )
  (:action stack
    :parameters (?x ?y - block)
    :precondition (and (not (HANDEMPTY))
    :effect (and (HANDEMPTY) (ON ?x ?y) (CLEAR ?x) (not (CLEAR ?y)))
  (:action unstack
    :parameters (?x ?y - block)
    :precondition (and (HANDEMPTY) (ON ?x ?y) (CLEAR ?x))
    :effect (and (not (HANDEMPTY)) (not (ON ?x ?y)) (CLEAR ?y)))
)
```