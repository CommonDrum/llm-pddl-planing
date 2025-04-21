(define (domain kitchen)
  (:requirements :strips :typing :action-costs)
  (:types
    item - object
    container - item
    utensil - item
    food - item
  )
  (:predicates
    (holding ?x - item)
    (available ?x - item)
    (used ?x - utensil)
  )
  (:functions
    (total-cost)
  )
  (:action take
    :parameters (?x - item)
    :precondition (available ?x)
    :effect (and (holding ?x)
                 (not (available ?x))
                 (increase (total-cost) 1))
  )
  (:action use
    :parameters (?x - utensil)
    :precondition (and (holding ?x) (not (used ?x)))
    :effect (and (used ?x)
                 (increase (total-cost) 1))
  )
)