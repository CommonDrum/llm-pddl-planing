(define (domain logistics-domain)
  (:requirements :strips :typing :equality)
  
  (:types
    depot distributor truck hoist pallet crate - object
  )

  (:predicates
    (at ?obj1 ?obj2)
    (on ?obj1 ?obj2)
    (available ?obj)
    (clear ?obj)
  )

  (:action Drive
    :parameters (?obj1 ?from ?to)
    :precondition (and
      (at ?obj1 ?from)
    )
    :effect (and
      (not (at ?obj1 ?from))
      (at ?obj1 ?to)
    )
  )

  (:action Lift
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (at ?obj2 ?loc)
      (on ?obj2 ?obj3)
    )
    :effect (and
      (on ?obj2 ?obj3)
    )
  )

  (:action Drop
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (at ?obj2 ?loc)
      (on ?obj2 ?obj3)
    )
    :effect (and
      (on ?obj2 ?obj3)
    )
  )

  (:action Load
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (at ?obj2 ?loc)
      (at ?obj3 ?loc)
    )
    :effect (and
      (at ?obj2 ?loc)
    )
  )

  (:action Unload
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (at ?obj2 ?loc)
      (at ?obj3 ?loc)
      (available ?obj1)
    )
    :effect (and
      (at ?obj2 ?loc)
    )
  )
)