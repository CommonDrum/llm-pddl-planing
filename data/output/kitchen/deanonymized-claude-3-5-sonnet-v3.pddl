(define (domain kitchen)
  (:requirements :typing :fluents :action-costs)
  
  (:types
    object
  )

  (:predicates
    (dummy)
    (action1_done ?obj - object)
    (action2_done ?obj - object)
  )

  (:functions
    (total-cost)
  )

  (:action TAKE
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (action1_done ?obj)
      (increase (total-cost) 1)
    )
  )

  (:action USE
    :parameters (?obj - object)
    :precondition (and)
    :effect (and
      (action2_done ?obj)
      (increase (total-cost) 1)
    )
  )
)