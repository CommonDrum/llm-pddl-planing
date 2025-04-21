(define (domain logistics)
(:requirements :strips :typing)

(:types
  city package truck airplane airport location - object
)

(:predicates
  (at ?x - object ?y - object)
  (in-city ?x - object ?y - city)
  (at ?obj - object ?loc - object)
  (in ?obj - object ?vehicle - object)
)

(:action LOAD-TRUCK
  :parameters (?obj - object ?vehicle - object ?loc - object)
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
  :parameters (?obj - object ?vehicle - object ?loc - object)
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
  :parameters (?obj - object ?vehicle - object ?loc - object)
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
  :parameters (?obj - object ?vehicle - object ?loc - object)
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
  :parameters (?vehicle - object ?from - object ?to - object ?city - object)
  :precondition (and
    (at ?vehicle ?from)
  )
  :effect (and
    (not (at ?vehicle ?from))
    (at ?vehicle ?to)
  )
)

(:action FLY-AIRPLANE
  :parameters (?vehicle - object ?from - object ?to - object)
  :precondition (and
    (at ?vehicle ?from)
  )
  :effect (and
    (not (at ?vehicle ?from))
    (at ?vehicle ?to)
  )
)
)