(define (domain kitchen)
  (:requirements :typing :fluents :negative-preconditions :conditional-effects :equality)
  
  (:types
    oobbjj
  )
  
  (:predicates
    (predicate23)
    (oobbjj_used ?o)
    (action2_performed ?o)
  )
  
  (:functions
    (total-cost)
  )
  
  (:action action1
    :parameters (?obj)
    :precondition (and
      (not (oobbjj_used ?obj))
    )
    :effect (and
      (oobbjj_used ?obj)
      (increase (total-cost) 1)
    )
  )
  
  (:action action2
    :parameters (?obj)
    :precondition (and
      (not (action2_performed ?obj))
    )
    :effect (and
      (action2_performed ?obj)
      (increase (total-cost) 1)
    )
  )
)