(define (domain domain_name)
  (:requirements :typing :fluents :action-costs)
  
  (:types
    object
  )

  (:predicates
    (predicate23)
    (processed ?obj - object)
  )

  (:functions
    (total-cost)
  )

  (:action action1
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (processed ?obj)
      (increase (total-cost) 1)
    )
  )

  (:action action2
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (processed ?obj)
      (increase (total-cost) 1)
    )
  )
)