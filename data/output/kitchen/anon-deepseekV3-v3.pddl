```pddl
(define (domain kitchen)
  (:requirements :strips :typing :action-costs)
  (:types
    object
  )
  (:predicates
    (predicate23)
  )
  (:functions
    (total-cost)
  )
  (:action action1
    :parameters (?x - object)
    :precondition ()
    :effect ()
  )
  (:action action2
    :parameters (?x - object)
    :precondition ()
    :effect ()
  )
)
```