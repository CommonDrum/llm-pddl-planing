(define (domain domain_name)
  (:requirements :typing :fluents :action-costs)
  
  (:types
    object
  )

  (:predicates
    (dummy)
    (processed ?obj - object)
  )

  (:functions
    (total-cost)
  )

  (:action TAKE
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (processed ?obj)
      (increase (total-cost) 1)
    )
  )

  (:action USE
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (processed ?obj)
      (increase (total-cost) 1)
    )
  )
)