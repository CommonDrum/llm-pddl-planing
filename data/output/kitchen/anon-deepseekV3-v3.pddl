```pddl
(define (domain domain_name)
  (:requirements :strips :typing :action-costs)
  (:types
    type1
  )
  (:predicates
    (predicate23)
  )
  (:functions
    (total-cost)
  )
  (:action action1
    :parameters (?o - type1)
    :precondition ()
    :effect ()
  )
  (:action action2
    :parameters (?o - type1)
    :precondition ()
    :effect ()
  )
)
```