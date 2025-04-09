```pddl
(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    object - city
    vehicle - object
    location - truck
    type11 - airplane
    type14 - airport
    type15 - location
  )
  (:predicates
    (at ?obj - (either vehicle location type11) ?loc - (either type14 type15))
    (intype16type1 ?loc1 - (either type14 type15) ?loc2 - object)
  )
  (:action DRIVEtype16TRUCK
    :parameters (?t - location ?from - type15 ?to - type15 ?c - object)
    :precondition (and (at ?t ?from) (intype16type1 ?from ?c) (intype16type1 ?to ?c))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  (:action LOADtype16TRUCK
    :parameters (?obj - vehicle ?t - location ?loc - type15)
    :precondition (and (at ?obj ?loc) (at ?t ?loc))
    :effect (and (not (at ?obj ?loc)) (at ?obj ?t))
  )
  (:action UNLOADtype16TRUCK
    :parameters (?obj - vehicle ?t - location ?loc - type15)
    :precondition (and (at ?obj ?t) (at ?t ?loc))
    :effect (and (not (at ?obj ?t)) (at ?obj ?loc))
  )
  (:action LOADtype16AIRPLANE
    :parameters (?obj - vehicle ?a - type11 ?apt - type14)
    :precondition (and (at ?obj ?apt) (at ?a ?apt))
    :effect (and (not (at ?obj ?apt)) (at ?obj ?a))
  )
  (:action UNLOADtype16AIRPLANE
    :parameters (?obj - vehicle ?a - type11 ?apt - type14)
    :precondition (and (at ?obj ?a) (at ?a ?apt))
    :effect (and (not (at ?obj ?a)) (at ?obj ?apt))
  )
  (:action FLYtype16AIRPLANE
    :parameters (?a - type11 ?from - type14 ?to - type14)
    :precondition (at ?a ?from)
    :effect (and (not (at ?a ?from)) (at ?a ?to))
  )
)
```