(define (domain logistics)
(:requirements :strips :typing)

(:types
  type2 type5 type7 type8 type9 type10 - oobbjj
)

(:predicates
  (predicate2 ?x - oobbjj ?y - oobbjj)
  (predicate3-type2 ?x - oobbjj ?y - type2)
  (at ?obj - oobbjj ?loc - oobbjj)
  (in ?obj - oobbjj ?vehicle - oobbjj)
)

(:action action1
  :parameters (?obj - oobbjj ?vehicle - oobbjj ?loc - oobbjj)
  :precondition (and
    (at ?obj ?loc)
    (at ?vehicle ?loc)
  )
  :effect (and
    (not (at ?obj ?loc))
    (in ?obj ?vehicle)
  )
)

(:action action2
  :parameters (?obj - oobbjj ?vehicle - oobbjj ?loc - oobbjj)
  :precondition (and
    (at ?obj ?loc)
    (at ?vehicle ?loc)
  )
  :effect (and
    (not (at ?obj ?loc))
    (in ?obj ?vehicle)
  )
)

(:action action3
  :parameters (?obj - oobbjj ?vehicle - oobbjj ?loc - oobbjj)
  :precondition (and
    (in ?obj ?vehicle)
    (at ?vehicle ?loc)
  )
  :effect (and
    (not (in ?obj ?vehicle))
    (at ?obj ?loc)
  )
)

(:action action4
  :parameters (?obj - oobbjj ?vehicle - oobbjj ?loc - oobbjj)
  :precondition (and
    (in ?obj ?vehicle)
    (at ?vehicle ?loc)
  )
  :effect (and
    (not (in ?obj ?vehicle))
    (at ?obj ?loc)
  )
)

(:action action5
  :parameters (?vehicle - oobbjj ?from - oobbjj ?to - oobbjj ?city - oobbjj)
  :precondition (and
    (at ?vehicle ?from)
  )
  :effect (and
    (not (at ?vehicle ?from))
    (at ?vehicle ?to)
  )
)

(:action action6
  :parameters (?vehicle - oobbjj ?from - oobbjj ?to - oobbjj)
  :precondition (and
    (at ?vehicle ?from)
  )
  :effect (and
    (not (at ?vehicle ?from))
    (at ?vehicle ?to)
  )
)
)