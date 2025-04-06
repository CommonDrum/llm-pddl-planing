```pddl
(define (domain depots)
  (:requirements :strips :typing)
  (:types
    location - object
    depot distributor - location
    vehicle - object
    truck - vehicle
    hoist - object
    surface - object
    pallet crate - surface
  )
  (:predicates
    (at ?x - object ?y - location)
    (on ?x - surface ?y - surface)
    (clear ?x - surface)
    (available ?h - hoist)
  )
  (:action lift
    :parameters (?h - hoist ?c - crate ?p - surface ?l - location)
    :precondition (and (at ?h ?l) (at ?p ?l) (on ?c ?p) (clear ?c) (available ?h))
    :effect (and (not (on ?c ?p)) (not (clear ?c)) (not (available ?h)) (clear ?p))
  )
  (:action drop
    :parameters (?h - hoist ?c - crate ?p - surface ?l - location)
    :precondition (and (at ?h ?l) (at ?p ?l) (clear ?p) (available ?h))
    :effect (and (on ?c ?p) (clear ?c) (available ?h) (not (clear ?p)))
  )
  (:action load
    :parameters (?h - hoist ?c - crate ?t - truck ?l - location)
    :precondition (and (at ?h ?l) (at ?t ?l) (clear ?c) (available ?h))
    :effect (and (not (at ?c ?l)) (not (clear ?c)) (available ?h)))
  )
  (:action unload
    :parameters (?h - hoist ?c - crate ?t - truck ?l - location)
    :precondition (and (at ?h ?l) (at ?t ?l) (available ?h))
    :effect (and (at ?c ?l) (clear ?c) (available ?h)))
  )
  (:action drive
    :parameters (?t - truck ?from - location ?to - location)
    :precondition (at ?t ?from)
    :effect (and (not (at ?t ?from)) (at ?t ?to)))
  )
)
```