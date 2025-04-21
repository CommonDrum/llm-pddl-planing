(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    location - object
    city - object
    package - object
    vehicle - object
    truck - vehicle
    airplane - vehicle
    airport - location
  )
  (:predicates
    (at ?v - vehicle ?loc - location)
    (at ?p - package ?loc - location)
    (in-city ?loc - location ?c - city)
    (in ?p - package ?v - vehicle)
  )
  (:action DRIVE-TRUCK
    :parameters (?t - truck ?from - location ?to - location ?c - city)
    :precondition (and
      (at ?t ?from)
      (in-city ?from ?c)
      (in-city ?to ?c)
    )
    :effect (and
      (not (at ?t ?from))
      (at ?t ?to)
    )
  )
  (:action LOAD-TRUCK
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and
      (at ?p ?loc)
      (at ?t ?loc)
    )
    :effect (and
      (not (at ?p ?loc))
      (in ?p ?t)
    )
  )
  (:action UNLOAD-TRUCK
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and
      (in ?p ?t)
      (at ?t ?loc)
    )
    :effect (and
      (not (in ?p ?t))
      (at ?p ?loc)
    )
  )
  (:action LOAD-AIRPLANE
    :parameters (?p - package ?a - airplane ?loc - airport)
    :precondition (and
      (at ?p ?loc)
      (at ?a ?loc)
    )
    :effect (and
      (not (at ?p ?loc))
      (in ?p ?a)
    )
  )
  (:action UNLOAD-AIRPLANE
    :parameters (?p - package ?a - airplane ?loc - airport)
    :precondition (and
      (in ?p ?a)
      (at ?a ?loc)
    )
    :effect (and
      (not (in ?p ?a))
      (at ?p ?loc)
    )
  )
  (:action FLY-AIRPLANE
    :parameters (?a - airplane ?from - airport ?to - airport)
    :precondition (and
      (at ?a ?from)
    )
    :effect (and
      (not (at ?a ?from))
      (at ?a ?to)
    )
  )
)