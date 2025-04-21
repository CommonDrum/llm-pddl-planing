```pddl
(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    type2 type5 type7 type8 type9 type10 - object
    truck airplane city location - object
  )
  (:predicates
    (predicate2 ?o1 - object ?o2 - object)
    (predicate3-type2 ?o1 - object ?o2 - type2)
    (at ?obj - object ?loc - location)
    (in ?obj - object ?veh - (either truck airplane))
    (in-city ?loc - location ?city - city)
    (is-truck ?t - truck)
    (is-airplane ?a - airplane)
    (is-location ?l - location)
    (is-city ?c - city)
  )
  (:action action1
    :parameters (?obj - object ?t - truck ?pos - location)
    :precondition (and (is-truck ?t) (at ?t ?pos) (is-location ?pos))
    :effect (and (not (at ?obj ?pos)) (in ?obj ?t))
  )
  (:action action2
    :parameters (?obj - object ?a - airplane ?apt - location)
    :precondition (and (is-airplane ?a) (at ?a ?apt) (is-location ?apt) (in ?obj ?a))
    :effect (and (not (in ?obj ?a)) (at ?obj ?apt))
  )
  (:action action3
    :parameters (?obj - object ?t - truck ?apt - location)
    :precondition (and (is-truck ?t) (at ?t ?apt) (is-location ?apt) (in ?obj ?t))
    :effect (and (not (in ?obj ?t)) (at ?obj ?apt))
  )
  (:action action4
    :parameters (?obj - object ?a - airplane ?apt - location)
    :precondition (and (is-airplane ?a) (at ?a ?apt) (is-location ?apt) (at ?obj ?apt))
    :effect (and (not (at ?obj ?apt)) (in ?obj ?a))
  )
  (:action action5
    :parameters (?t - truck ?from - location ?to - location ?c - city)
    :precondition (and (is-truck ?t) (at ?t ?from) (is-location ?from) (is-location ?to) (in-city ?from ?c) (in-city ?to ?c))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  (:action action6
    :parameters (?a - airplane ?from - location ?to - location)
    :precondition (and (is-airplane ?a) (at ?a ?from) (is-location ?from) (is-location ?to))
    :effect (and (not (at ?a ?from)) (at ?a ?to))
  )
)
```