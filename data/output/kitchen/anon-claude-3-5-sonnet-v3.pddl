(define (domain kitchen)
  (:requirements :typing :fluents :action-costs)
  
  (:types
    object
  )

  (:predicates
    (predicate23)
    (action1_done ?obj - object)
    (action2_done ?obj - object)
  )

  (:functions
    (total-cost)
  )

  (:action action1
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (action1_done ?obj)
      (increase (total-cost) 1)
    )
  )

  (:action action2
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (action2_done ?obj)
      (increase (total-cost) 1)
    )
  )
)