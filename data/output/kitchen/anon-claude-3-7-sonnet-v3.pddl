(define (domain kitchen)
  (:requirements :typing :fluents :negative-preconditions :conditional-effects :equality)
  
  (:types
    object
  )
  
  (:predicates
    (predicate23)
    (object_used ?o)
    (action2_performed ?o)
  )
  
  (:functions
    (total-cost)
  )
  
  (:action action1
    :parameters (?obj)
    :precondition (and
      (not (object_used ?obj))
    )
    :effect (and
      (object_used ?obj)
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