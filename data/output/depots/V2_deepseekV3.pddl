```lisp
(define (domain depots)
  (:requirements :strips :typing)
  (:types
    location depot distributor - place
    truck hoist - agent
    pallet crate - object
  )
  (:predicates
    (at ?obj - object ?loc - place)
    (on ?crate - crate ?obj - object)
    (clear ?obj - object)
    (available ?hoist - hoist)
    (lifting ?hoist - hoist ?crate - crate)
  )
  (:action lift
    :parameters (?hoist - hoist ?crate - crate ?pallet - pallet ?loc - place)
    :precondition (and (at ?hoist ?loc) (at ?crate ?loc) (on ?crate ?pallet) (clear ?crate) (available ?hoist))
    :effect (and (not (on ?crate ?pallet)) (not (clear ?crate)) (lifting ?hoist ?crate) (not (available ?hoist)) (clear ?pallet))
  )
  (:action drop
    :parameters (?hoist - hoist ?crate - crate ?pallet - pallet ?loc - place)
    :precondition (and (at ?hoist ?loc) (lifting ?hoist ?crate) (clear ?pallet))
    :effect (and (not (lifting ?hoist ?crate)) (on ?crate ?pallet) (clear ?crate) (available ?hoist) (not (clear ?pallet)))
  )
  (:action load
    :parameters (?hoist - hoist ?crate - crate ?truck - truck ?loc - place)
    :precondition (and (at ?hoist ?loc) (at ?truck ?loc) (lifting ?hoist ?crate))
    :effect (and (not (lifting ?hoist ?crate)) (at ?crate ?loc) (clear ?crate) (available ?hoist))
  )
  (:action unload
    :parameters (?hoist - hoist ?crate - crate ?truck - truck ?loc - place)
    :precondition (and (at ?hoist ?loc) (at ?truck ?loc) (at ?crate ?loc) (clear ?crate))
    :effect (and (lifting ?hoist ?crate) (not (at ?crate ?loc)) (not (clear ?crate)) (not (available ?hoist)))
  )
  (:action drive
    :parameters (?truck - truck ?from - place ?to - place)
    :precondition (and (at ?truck ?from))
    :effect (and (not (at ?truck ?from)) (at ?truck ?to))
  )
)
```