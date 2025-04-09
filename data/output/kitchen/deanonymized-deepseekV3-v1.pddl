```pddl
(define (domain kitchen)
  (:requirements :strips :typing :action-costs)
  (:types
    object
  )
  (:predicates
    (made_cereals-cost)
    (made_dinner)
  )
  (:action TAKE
    :parameters (?x - object)
    :precondition (and)
    :effect (and)
  )
  (:action USE
    :parameters (?x - object)
    :precondition (and)
    :effect (and)
  )
)
```