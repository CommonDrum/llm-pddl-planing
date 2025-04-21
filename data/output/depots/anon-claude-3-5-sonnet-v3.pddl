(define (domain depots)
  (:requirements :typing :equality)
  (:types
    type4 type5 type6 type7 type9 type10 - object
  )

  (:predicates
    (predicate1 ?x ?y)
    (predicate2 ?x ?y)
    (predicate5 ?x)
    (predicate6 ?x)
  )

  (:action action1
    :parameters (?obj ?from ?to)
    :precondition (and
      (predicate1 ?obj ?from)
    )
    :effect (and
      (not (predicate1 ?obj ?from))
      (predicate1 ?obj ?to)
    )
  )

  (:action action2
    :parameters (?hoist ?crate ?surface ?place)
    :precondition (and
      (predicate1 ?crate ?place)
      (predicate2 ?crate ?surface)
    )
    :effect (and
      (predicate2 ?crate ?hoist)
      (not (predicate2 ?crate ?surface))
    )
  )

  (:action action3
    :parameters (?hoist ?crate ?surface ?place)
    :precondition (and
      (predicate1 ?crate ?place)
      (predicate2 ?crate ?hoist)
    )
    :effect (and
      (not (predicate2 ?crate ?hoist))
      (predicate2 ?crate ?surface)
    )
  )

  (:action action4
    :parameters (?hoist ?crate ?obj ?place)
    :precondition (and
      (predicate1 ?crate ?place)
      (predicate2 ?crate ?hoist)
    )
    :effect (and
      (predicate2 ?crate ?obj)
      (not (predicate2 ?crate ?hoist))
    )
  )

  (:action action5
    :parameters (?hoist ?crate ?obj ?place)
    :precondition (and
      (predicate1 ?crate ?place)
      (predicate2 ?crate ?obj)
    )
    :effect (and
      (predicate2 ?crate ?hoist)
      (not (predicate2 ?crate ?obj))
    )
  )
)