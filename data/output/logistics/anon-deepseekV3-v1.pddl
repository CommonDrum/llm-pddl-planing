```pddl
(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    type1 - city
    type6 - object
    type10 - truck
    type11 - airplane
    type14 - airport
    type15 - location
  )
  (:predicates
    (predicate2 ?obj - (either type6 type10 type11) ?loc - (either type14 type15))
    (intype16type1 ?loc1 - (either type14 type15) ?loc2 - type1)
  )
  (:action DRIVEtype16TRUCK
    :parameters (?t - type10 ?from - type15 ?to - type15 ?c - type1)
    :precondition (and (predicate2 ?t ?from) (intype16type1 ?from ?c) (intype16type1 ?to ?c))
    :effect (and (not (predicate2 ?t ?from)) (predicate2 ?t ?to))
  )
  (:action LOADtype16TRUCK
    :parameters (?obj - type6 ?t - type10 ?loc - type15)
    :precondition (and (predicate2 ?obj ?loc) (predicate2 ?t ?loc))
    :effect (and (not (predicate2 ?obj ?loc)) (predicate2 ?obj ?t))
  )
  (:action UNLOADtype16TRUCK
    :parameters (?obj - type6 ?t - type10 ?loc - type15)
    :precondition (and (predicate2 ?obj ?t) (predicate2 ?t ?loc))
    :effect (and (not (predicate2 ?obj ?t)) (predicate2 ?obj ?loc))
  )
  (:action LOADtype16AIRPLANE
    :parameters (?obj - type6 ?a - type11 ?apt - type14)
    :precondition (and (predicate2 ?obj ?apt) (predicate2 ?a ?apt))
    :effect (and (not (predicate2 ?obj ?apt)) (predicate2 ?obj ?a))
  )
  (:action UNLOADtype16AIRPLANE
    :parameters (?obj - type6 ?a - type11 ?apt - type14)
    :precondition (and (predicate2 ?obj ?a) (predicate2 ?a ?apt))
    :effect (and (not (predicate2 ?obj ?a)) (predicate2 ?obj ?apt))
  )
  (:action FLYtype16AIRPLANE
    :parameters (?a - type11 ?from - type14 ?to - type14)
    :precondition (predicate2 ?a ?from)
    :effect (and (not (predicate2 ?a ?from)) (predicate2 ?a ?to))
  )
)
```