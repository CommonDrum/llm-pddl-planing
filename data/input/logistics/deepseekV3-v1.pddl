```pddl
(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    location city - object
    package - object
    truck airplane - object
    airport - location
  )
  
  (:predicates
    (at ?obj - (either truck airplane package) ?loc - (either location airport))
    (in-city ?loc - (either location airport) ?c - city)
    (in ?p - package ?v - (either truck airplane))
  )
  
  (:action DRIVE-TRUCK
    :parameters (?t - truck ?from - location ?to - location ?c - city)
    :precondition (and (at ?t ?from) (in-city ?from ?c) (in-city ?to ?c))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  
  (:action LOAD-TRUCK
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?t ?loc) (at ?p ?loc))
    :effect (and (not (at ?p ?loc)) (in ?p ?t))
  
  (:action UNLOAD-TRUCK
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?t ?loc) (in ?p ?t))
    :effect (and (not (in ?p ?t)) (at ?p ?loc))
  
  (:action LOAD-AIRPLANE
    :parameters (?p - package ?a - airplane ?apt - airport)
    :precondition (and (at ?a ?apt) (at ?p ?apt))
    :effect (and (not (at ?p ?apt)) (in ?p ?a))
  )
  
  (:action UNLOAD-AIRPLANE
    :parameters (?p - package ?a - airplane ?apt - airport)
    :precondition (and (at ?a ?apt) (in ?p ?a))
    :effect (and (not (in ?p ?a)) (at ?p ?apt))
  )
  
  (:action FLY-AIRPLANE
    :parameters (?a - airplane ?from - airport ?to - airport)
    :precondition (at ?a ?from)
    :effect (and (not (at ?a ?from)) (at ?a ?to))
  )
)
```