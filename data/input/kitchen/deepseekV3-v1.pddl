```pddl
(define (domain kitchen)
  (:requirements :strips :typing :equality :action-costs)
  (:types
    item
  )
  (:predicates
    (holding ?x - item)
    (dummy)
  )
  (:functions
    (total-cost)
  )
  (:action take
    :parameters (?x - item)
    :precondition (not (holding ?x))
    :effect (and (holding ?x) (increase (total-cost) 1))
  )
  (:action use
    :parameters (?x - item)
    :precondition (holding ?x)
    :effect (and (not (holding ?x)) (increase (total-cost) 1))
  )
)
```