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
    (at ?x - (either vehicle hoist surface) ?y - location)
    (on ?x - crate ?y - surface)
    (clear ?x - surface)
    (available ?h - hoist)
  )
  (:action lift
    :parameters (?h - hoist ?c - crate ?s - surface ?l - location)
    :precondition (and (available ?h) (at ?h ?l) (at ?c ?l) (on ?c ?s) (clear ?c))
    :effect (and (not (on ?c ?s)) (not (clear ?c)) (clear ?s) (not (available ?h)) (not (at ?c ?l)))
  )
  (:action drop
    :parameters (?h - hoist ?c - crate ?s - surface ?l - location)
    :precondition (and (available ?h) (at ?h ?l) (clear ?s) (not (available ?h)))
    :effect (and (on ?c ?s) (clear ?c) (not (clear ?s)) (available ?h) (at ?c ?l)))
  )
  (:action load
    :parameters (?h - hoist ?c - crate ?t - truck ?l - location)
    :precondition (and (available ?h) (at ?h ?l) (at ?t ?l) (at ?c ?l) (clear ?c)))
    :effect (and (not (at ?c ?l)) (not (clear ?c)) (available ?h)))
  )
  (:action unload
    :parameters (?h - hoist ?c - crate ?t - truck ?l - location)
    :precondition (and (available ?h) (at ?h ?l) (at ?t ?l)))
    :effect (and (at ?c ?l) (clear ?c) (not (available ?h))))
  )
  (:action drive
    :parameters (?t - truck ?from - location ?to - location)
    :precondition (at ?t ?from))
    :effect (and (not (at ?t ?from)) (at ?t ?to)))
  )
)
```