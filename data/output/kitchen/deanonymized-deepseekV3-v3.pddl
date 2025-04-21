(define (domain kitchen)
  (:requirements :strips :typing :action-costs)
  (:types
    object
  )
  (:predicates
    (dummy)
  )
  (:functions
    (total-cost)
  )
  (:action TAKE
    :parameters (?x - object)
    :precondition ()
    :effect ()
  )
  (:action USE
    :parameters (?x - object)
    :precondition ()
    :effect ()
  )
)
