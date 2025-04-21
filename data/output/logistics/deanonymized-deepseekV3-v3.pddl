(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    city package truck airplane airport location - oobbjj
    truck airplane city location - oobbjj
  )
  (:predicates
    (at ?o1 - oobbjj ?o2 - oobbjj)
    (in-city ?o1 - oobbjj ?o2 - city)
    (at ?obj - oobbjj ?loc - location)
    (in ?obj - oobbjj ?veh - (either truck airplane))
    (in-city ?loc - location ?city - city)
    (is-truck ?t - truck)
    (is-airplane ?a - airplane)
    (is-location ?l - location)
    (is-city ?c - city)
  )
  (:action LOAD-TRUCK
    :parameters (?obj - oobbjj ?t - truck ?pos - location)
    :precondition (and (is-truck ?t) (at ?t ?pos) (is-location ?pos))
    :effect (and (not (at ?obj ?pos)) (in ?obj ?t))
  )
  (:action LOAD-AIRPLANE
    :parameters (?obj - oobbjj ?a - airplane ?apt - location)
    :precondition (and (is-airplane ?a) (at ?a ?apt) (is-location ?apt) (in ?obj ?a))
    :effect (and (not (in ?obj ?a)) (at ?obj ?apt))
  )
  (:action UNLOAD-TRUCK
    :parameters (?obj - oobbjj ?t - truck ?apt - location)
    :precondition (and (is-truck ?t) (at ?t ?apt) (is-location ?apt) (in ?obj ?t))
    :effect (and (not (in ?obj ?t)) (at ?obj ?apt))
  )
  (:action UNLOAD-AIRPLANE
    :parameters (?obj - oobbjj ?a - airplane ?apt - location)
    :precondition (and (is-airplane ?a) (at ?a ?apt) (is-location ?apt) (at ?obj ?apt))
    :effect (and (not (at ?obj ?apt)) (in ?obj ?a))
  )
  (:action DRIVE-TRUCK
    :parameters (?t - truck ?from - location ?to - location ?c - city)
    :precondition (and (is-truck ?t) (at ?t ?from) (is-location ?from) (is-location ?to) (in-city ?from ?c) (in-city ?to ?c))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  (:action FLY-AIRPLANE
    :parameters (?a - airplane ?from - location ?to - location)
    :precondition (and (is-airplane ?a) (at ?a ?from) (is-location ?from) (is-location ?to))
    :effect (and (not (at ?a ?from)) (at ?a ?to))
  )
)
