(define (domain depots)
  (:requirements :typing :equality)
  (:types
    depot distributor truck hoist pallet crate - oobbjj
  )

  (:predicates
    (at ?x ?y)
    (on ?x ?y)
    (available ?x)
    (clear ?x)
  )

  (:action Drive
    :parameters (?obj ?from ?to)
    :precondition (and
      (at ?obj ?from)
    )
    :effect (and
      (not (at ?obj ?from))
      (at ?obj ?to)
    )
  )

  (:action Lift
    :parameters (?hoist ?crate ?surface ?place)
    :precondition (and
      (at ?crate ?place)
      (on ?crate ?surface)
    )
    :effect (and
      (on ?crate ?hoist)
      (not (on ?crate ?surface))
    )
  )

  (:action Drop
    :parameters (?hoist ?crate ?surface ?place)
    :precondition (and
      (at ?crate ?place)
      (on ?crate ?hoist)
    )
    :effect (and
      (not (on ?crate ?hoist))
      (on ?crate ?surface)
    )
  )

  (:action Load
    :parameters (?hoist ?crate ?obj ?place)
    :precondition (and
      (at ?crate ?place)
      (on ?crate ?hoist)
    )
    :effect (and
      (on ?crate ?obj)
      (not (on ?crate ?hoist))
    )
  )

  (:action Unload
    :parameters (?hoist ?crate ?obj ?place)
    :precondition (and
      (at ?crate ?place)
      (on ?crate ?obj)
    )
    :effect (and
      (on ?crate ?hoist)
      (not (on ?crate ?obj))
    )
  )
)