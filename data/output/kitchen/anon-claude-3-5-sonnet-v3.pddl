(define (domain kitchen)
  (:requirements :typing :fluents :action-costs)
  
  (:types
    oobbjj
  )

  (:predicates
    (predicate23)
    (action1_done ?obj - oobbjj)
    (action2_done ?obj - oobbjj)
  )

  (:functions
    (total-cost)
  )

  (:action action1
    :parameters (?obj - oobbjj)
    :precondition (and)
    :effect (and
      (action1_done ?obj)
      (increase (total-cost) 1)
    )
  )

  (:action action2
    :parameters (?obj - oobbjj)
    :precondition (and)
    :effect (and
      (action2_done ?obj)
      (increase (total-cost) 1)
    )
  )
)