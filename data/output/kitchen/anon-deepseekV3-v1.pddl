```pddl
(define (domain kitchen)
  (:requirements :strips :typing :action-costs)
  (:types
    object
  )
  (:predicates
    (predicate5-cost)
    (predicate14)
  )
  (:action action1
    :parameters (?x - object)
    :precondition (and)
    :effect (and)
  )
  (:action action2
    :parameters (?x - object)
    :precondition (and)
    :effect (and)
  )
)
```