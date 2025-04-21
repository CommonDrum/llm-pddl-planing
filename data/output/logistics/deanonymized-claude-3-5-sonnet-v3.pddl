(define (domain logistics)
(:requirements :strips :typing)

(:types
  city package truck airplane airport location - oobbjj
)

(:predicates
  (at ?x - oobbjj ?y - oobbjj)
  (in-city ?x - oobbjj ?y - city)
  (at ?obj - oobbjj ?loc - oobbjj)
  (in ?obj - oobbjj ?vehicle - oobbjj)
)

(:action LOAD-TRUCK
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

(:action LOAD-AIRPLANE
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

(:action UNLOAD-TRUCK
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

(:action UNLOAD-AIRPLANE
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

(:action DRIVE-TRUCK
  :parameters (?vehicle - oobbjj ?from - oobbjj ?to - oobbjj ?city - oobbjj)
  :precondition (and
    (at ?vehicle ?from)
  )
  :effect (and
    (not (at ?vehicle ?from))
    (at ?vehicle ?to)
  )
)

(:action FLY-AIRPLANE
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