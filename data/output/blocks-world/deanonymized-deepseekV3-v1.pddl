```pddl
(define (domain blocks)
  (:requirements :strips :typing)
  (:types block)
  (:predicates 
    (on ?x - block)
    (ontable)
    (handempty ?x - block)
    (holding ?x ?y - block)
  )
  (:action pick-up
    :parameters (?x - block)
    :precondition (and (handempty ?x))
    :effect (and (on ?x) (not (handempty ?x)))
  )
  (:action put-down
    :parameters (?x - block)
    :precondition (and (on ?x))
    :effect (and (handempty ?x) (not (on ?x)))
  )
  (:action stack
    :parameters (?x ?y - block)
    :precondition (and (on ?x) (on ?y))
    :effect (and (holding ?x ?y) (not (on ?x)))
  )
  (:action unstack
    :parameters (?x ?y - block)
    :precondition (and (on ?x) (on ?y))
    :effect (and (holding ?x ?y))
  )
)
```