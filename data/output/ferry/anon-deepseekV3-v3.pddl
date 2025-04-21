(define (domain ferry)
  (:requirements :strips :typing)
  (:types
    oobbjj - oobbjj_type
    location - oobbjj_type
  )
  (:predicates
    (predicate1 ?o1 - oobbjj ?o2 - oobbjj)
    (predicate2 ?o - oobbjj)
    (predicate3 ?o - oobbjj)
    (predicate4 ?o - oobbjj)
    (predicate5 ?o1 - oobbjj ?o2 - oobbjj)
    (predicate6)
    (at ?o - oobbjj ?l - location)
    (connected ?l1 - location ?l2 - location)
  )
  (:action action1
    :parameters (?from - location ?to - location)
    :precondition (and (connected ?from ?to))
    :effect (and)
  )
  (:action action2
    :parameters (?obj - oobbjj ?loc - location)
    :precondition (and (predicate2 ?obj))
    :effect (and (at ?obj ?loc))
  )
  (:action action3
    :parameters (?obj - oobbjj ?loc - location)
    :precondition (and (predicate2 ?obj) (predicate5 ?obj ?loc))
    :effect (and (at ?obj ?loc))
  )
)
