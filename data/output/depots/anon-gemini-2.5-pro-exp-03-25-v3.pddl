```pddl
(define (domain depots-domain)
  (:requirements :strips :typing)

  (:types
    place - object
    locatable - object
    truck - locatable
    hoist - locatable
    item - locatable
    surface - item
    pallet - surface
    crate - surface
  )

  (:predicates
    (at ?obj - locatable ?p - place)
    (on ?c - crate ?s - surface)
    (in ?c - crate ?t - truck)
    (holding ?h - hoist ?c - crate)
    (available ?h - hoist)
    (clear ?s - surface)
  )

  (:action Drive
    :parameters (?t - truck ?loc-from - place ?loc-to - place)
    :precondition (and
      (at ?t ?loc-from)
    )
    :effect (and
      (not (at ?t ?loc-from))
      (at ?t ?loc-to)
    )
  )

  (:action Lift
    :parameters (?h - hoist ?c - crate ?s - surface ?p - place)
    :precondition (and
      (at ?h ?p)
      (available ?h)
      (at ?c ?p)
      (on ?c ?s)
      (clear ?c)
    )
    :effect (and
      (not (at ?c ?p))
      (not (clear ?c))
      (not (on ?c ?s))
      (not (available ?h))
      (holding ?h ?c)
      (clear ?s)
    )
  )

  (:action Drop
    :parameters (?h - hoist ?c - crate ?s - surface ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?s ?p)
      (clear ?s)
      (holding ?h ?c)
    )
    :effect (and
      (not (holding ?h ?c))
      (not (clear ?s))
      (available ?h)
      (at ?c ?p)
      (clear ?c)
      (on ?c ?s)
    )
  )

  (:action Load
    :parameters (?h - hoist ?c - crate ?t - truck ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?t ?p)
      (holding ?h ?c)
    )
    :effect (and
      (not (holding ?h ?c))
      (available ?h)
      (in ?c ?t)
    )
  )

  (:action Unload
    :parameters (?h - hoist ?c - crate ?t - truck ?p - place)
    :precondition (and
      (at ?h ?p)
      (at ?t ?p)
      (available ?h)
      (in ?c ?t)
    )
    :effect (and
      (not (in ?c ?t))
      (not (available ?h))
      (holding ?h ?c)
    )
  )
)
```