```pddl
(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    location city - object
    package vehicle - object
    truck airplane - vehicle
    airport - location
  )
  (:predicates
    (at ?v - vehicle ?l - location)
    (in-city ?l - location ?c - city)
    (in-truck ?p - package ?t - truck)
    (in-airplane ?p - package ?a - airplane)
  )
  (:action DRIVE-TRUCK
    :parameters (?t - truck ?from - location ?to - location ?c - city)
    :precondition (and (at ?t ?from) (in-city ?from ?c) (in-city ?to ?c))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  (:action LOAD-TRUCK
    :parameters (?p - package ?t - truck ?l - location)
    :precondition (and (at ?t ?l) (at ?p ?l))
    :effect (and (not (at ?p ?l)) (in-truck ?p ?t))
  )
  (:action UNLOAD-TRUCK
    :parameters (?p - package ?t - truck ?l - location)
    :precondition (and (in-truck ?p ?t) (at ?t ?l))
    :effect (and (not (in-truck ?p ?t)) (at ?p ?l))
  )
  (:action LOAD-AIRPLANE
    :parameters (?p - package ?a - airplane ?apt - airport)
    :precondition (and (at ?a ?apt) (at ?p ?apt))
    :effect (and (not (at ?p ?apt)) (in-airplane ?p ?a))
  )
  (:action UNLOAD-AIRPLANE
    :parameters (?p - package ?a - airplane ?apt - airport)
    :precondition (and (in-airplane ?p ?a) (at ?a ?apt))
    :effect (and (not (in-airplane ?p ?a)) (at ?p ?apt))
  )
  (:action FLY-AIRPLANE
    :parameters (?a - airplane ?from - airport ?to - airport)
    :precondition (at ?a ?from)
    :effect (and (not (at ?a ?from)) (at ?a ?to))
  )
)
```