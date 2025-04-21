(define (domain kitchen)
  (:requirements :strips :typing :fluents)
  
  (:types
    item - object
    container - item
    utensil - item
    food - item
    appliance - object
  )
  
  (:predicates
    (holding ?i - item)
    (available ?i - item)
    (dummy)
    (toasted ?b - food)
  )
  
  (:functions
    (total-cost)
  )
  
  (:action take
    :parameters (?i - item)
    :precondition (and 
      (available ?i)
      (not (holding ?i))
    )
    :effect (and
      (holding ?i)
      (increase (total-cost) 1)
    )
  )
  
  (:action use
    :parameters (?a - appliance)
    :precondition (and
      (= ?a toaster)
      (holding bread)
    )
    :effect (and
      (toasted bread)
      (increase (total-cost) 1)
    )
  )
)