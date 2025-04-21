(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    city package truck airplane airport location - object
    truck airplane city location - object
  )
  (:predicates
    (at ?o1 - object ?o2 - object)
    (in-city ?o1 - object ?o2 - city)
    (at ?obj - object ?loc - location)
    (in ?obj - object ?veh - (either truck airplane))
    (in-city ?loc - location ?city - city)
    (is-truck ?t - truck)
    (is-airplane ?a - airplane)
    (is-location ?l - location)
    (is-city ?c - city)
  )
  (:action LOAD-TRUCK
    :parameters (?obj - object ?t - truck ?pos - location)
    :precondition (and (is-truck ?t) (at ?t ?pos) (is-location ?pos))
    :effect (and (not (at ?obj ?pos)) (in ?obj ?t))
  )
  (:action LOAD-AIRPLANE
    :parameters (?obj - object ?a - airplane ?apt - location)
    :precondition (and (is-airplane ?a) (at ?a ?apt) (is-location ?apt) (in ?obj ?a))
    :effect (and (not (in ?obj ?a)) (at ?obj ?apt))
  )
  (:action UNLOAD-TRUCK
    :parameters (?obj - object ?t - truck ?apt - location)
    :precondition (and (is-truck ?t) (at ?t ?apt) (is-location ?apt) (in ?obj ?t))
    :effect (and (not (in ?obj ?t)) (at ?obj ?apt))
  )
  (:action UNLOAD-AIRPLANE
    :parameters (?obj - object ?a - airplane ?apt - location)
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
