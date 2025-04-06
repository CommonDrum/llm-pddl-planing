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
    :precondition (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ONTABLE ?x)) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (and (not (HANDEMPTY)))
    :effect (and (ONTABLE ?x) (CLEAR ?x) (HANDEMPTY))
  )
  (:action stack
    :parameters (?x ?y - block)
    :precondition (and (not (HANDEMPTY) (CLEAR ?y))
    :effect (and (ON ?x ?y) (not (CLEAR ?y)) (CLEAR ?x) (HANDEMPTY))
  )
  (:action unstack
    :parameters (?x ?y - block)
    :precondition (and (ON ?x ?y) (CLEAR ?x) (HANDEMPTY))
    :effect (and (not (ON ?x ?y)) (CLEAR ?y) (not (CLEAR ?x)) (not (HANDEMPTY)))
  )
)
```