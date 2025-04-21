```pddl
(define (domain domain_name)
  (:requirements :strips :typing :action-costs)
  (:types
    objects
  )
  (:predicates
    (dummy)
  )
  (:functions
    (total-cost)
  )
  (:action TAKE
    :parameters (?o - objects)
    :precondition ()
    :effect ()
  )
  (:action USE
    :parameters (?o - objects)
    :precondition ()
    :effect ()
  )
)
```