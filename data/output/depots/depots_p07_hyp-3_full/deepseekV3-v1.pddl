```lisp
(define (domain depots)
  (:requirements :strips :typing)
  (:types
    location depot distributor - place
    truck hoist - vehicle
    pallet crate - object
  )
  (:predicates
    (at ?x - object ?y - place)
    (on ?x - crate ?y - object)
    (clear ?x - object)
    (available ?x - hoist)
  )
  (:action lift
    :parameters (?h - hoist ?c - crate ?p - pallet ?l - place)
    :precondition (and (at ?h ?l) (at ?p ?l) (on ?c ?p) (clear ?c) (available ?h))
    :effect (and (not (on ?c ?p)) (not (clear ?c)) (clear ?p) (not (available ?h)))
  )
  (:action drop
    :parameters (?h - hoist ?c - crate ?p - pallet ?l - place)
    :precondition (and (at ?h ?l) (at ?p ?l) (clear ?p) (not (available ?h)))
    :effect (and (on ?c ?p) (clear ?c) (not (clear ?p)) (available ?h))
  )
  (:action load
    :parameters (?h - hoist ?c - crate ?t - truck ?l - place)
    :precondition (and (at ?h ?l) (at ?t ?l) (clear ?c) (available ?h))
    :effect (and (not (clear ?c)) (not (available ?h)) (at ?c ?t))
  )
  (:action unload
    :parameters (?h - hoist ?c - crate ?t - truck ?l - place)
    :precondition (and (at ?h ?l) (at ?t ?l) (at ?c ?t) (not (available ?h)))
    :effect (and (clear ?c) (available ?h) (not (at ?c ?t))
  )
  (:action drive
    :parameters (?t - truck ?from - place ?to - place)
    :precondition (and (at ?t ?from))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
)
```
