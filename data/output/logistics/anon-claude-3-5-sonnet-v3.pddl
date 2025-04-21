(define (domain logistics)
(:requirements :strips :typing)

(:types
  type2 type5 type7 type8 type9 type10 - object
)

(:predicates
  (predicate2 ?x - object ?y - object)
  (predicate3-type2 ?x - object ?y - type2)
  (at ?obj - object ?loc - object)
  (in ?obj - object ?vehicle - object)
)

(:action action1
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

(:action action2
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

(:action action3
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

(:action action4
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

(:action action5
  :parameters (?vehicle - object ?from - object ?to - object ?city - object)
  :precondition (and
    (at ?vehicle ?from)
  )
  :effect (and
    (not (at ?vehicle ?from))
    (at ?vehicle ?to)
  )
)

(:action action6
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