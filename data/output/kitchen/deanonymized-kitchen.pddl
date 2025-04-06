```pddl
(define (domain kitchen)
  (:requirements :strips :typing :equality :action-costs)
  (:types
    item
  )
  (:predicates
    (dummy)
    (taken ?x - item)
  )
  (:functions
    (total-cost)
  )
  (:action take
    :parameters (?i - item)
    :precondition (not (taken ?i))
    :effect (and (taken ?i) (increase (total-cost) 1))
  )
  (:action use
    :parameters (?i - item)
    :precondition (not (taken ?i))
    :effect (and (taken ?i) (increase (total-cost) 1))
  )
)
```