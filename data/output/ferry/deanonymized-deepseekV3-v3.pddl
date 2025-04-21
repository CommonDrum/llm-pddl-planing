(define (domain ferry)
  (:requirements :strips :typing)
  (:types
    oobbjj - oobbjj_type
    location - oobbjj_type
  )
  (:predicates
    (not-eq ?o1 - oobbjj ?o2 - oobbjj)
    (car ?o - oobbjj)
    (location ?o - oobbjj)
    (at-ferry ?o - oobbjj)
    (at ?o1 - oobbjj ?o2 - oobbjj)
    (empty-ferry)
    (at ?o - oobbjj ?l - location)
    (connected ?l1 - location ?l2 - location)
  )
  (:action sail
    :parameters (?from - location ?to - location)
    :precondition (and (connected ?from ?to))
    :effect (and)
  )
  (:action board
    :parameters (?obj - oobbjj ?loc - location)
    :precondition (and (car ?obj))
    :effect (and (at ?obj ?loc))
  )
  (:action debark
    :parameters (?obj - oobbjj ?loc - location)
    :precondition (and (car ?obj) (at ?obj ?loc))
    :effect (and (at ?obj ?loc))
  )
)
