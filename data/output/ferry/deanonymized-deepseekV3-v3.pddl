(define (domain ferry)
  (:requirements :strips :typing)
  (:types
    object - object_type
    location - object_type
  )
  (:predicates
    (not-eq ?o1 - object ?o2 - object)
    (car ?o - object)
    (location ?o - object)
    (at-ferry ?o - object)
    (at ?o1 - object ?o2 - object)
    (empty-ferry)
    (at ?o - object ?l - location)
    (connected ?l1 - location ?l2 - location)
  )
  (:action sail
    :parameters (?from - location ?to - location)
    :precondition (and (connected ?from ?to))
    :effect (and)
  )
  (:action board
    :parameters (?obj - object ?loc - location)
    :precondition (and (car ?obj))
    :effect (and (at ?obj ?loc))
  )
  (:action debark
    :parameters (?obj - object ?loc - location)
    :precondition (and (car ?obj) (at ?obj ?loc))
    :effect (and (at ?obj ?loc))
  )
)
