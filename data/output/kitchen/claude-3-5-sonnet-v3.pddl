(define (domain kitchen)
  (:requirements :strips :typing :action-costs)
  
  (:types
    item - oobbjj
  )

  (:predicates
    (dummy)
    (available ?x - item)
    (holding ?x - item)
    (toaster_ready)
  )

  (:functions
    (total-cost)
  )

  (:action take
    :parameters (?item - item)
    :precondition (and
      (not (holding ?item))
    )
    :effect (and
      (holding ?item)
      (increase (total-cost) 1)
    )
  )

  (:action use_toaster
    :parameters ()
    :precondition (and
      (dummy)
    )
    :effect (and
      (toaster_ready)
      (increase (total-cost) 1)
    )
  )

  (:action release
    :parameters (?item - item)
    :precondition (and
      (holding ?item)
    )
    :effect (and
      (not (holding ?item))
      (increase (total-cost) 1)
    )
  )
)