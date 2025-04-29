(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    object
  )

  (:predicates
    (hole ?obj1 ?obj2 ?obj3)
    (nail-in ?obj1 ?obj2)
    (welded ?obj1 ?obj2 ?obj3)
    (can-use-tool ?obj1 ?obj2)
    (mounted ?obj1 ?obj2 ?obj3)
    (worker ?obj)
    (tool ?obj)
    (welder ?obj)
    (hammer ?obj)
    (drill ?obj)
    (piece ?obj)
    (surface ?obj)
    (hands-free ?obj)
    (available ?obj)
  )

  (:action pick-up-tool
    :parameters (?agent ?obj)
    :precondition (and
      (worker ?agent)
      (tool ?obj)
      (can-use-tool ?agent ?obj)
      (available ?obj)
    )
    :effect (and
      (not (tool ?obj))
      (nail-in ?agent ?obj)
    )
  )

  (:action drill-hole
    :parameters (?agent ?obj1 ?obj2)
    :precondition (and
      (nail-in ?agent ?obj1)
      (drill ?obj1)
      (surface ?obj2)
    )
    :effect (and
      (hole ?agent ?obj1 ?obj2)
    )
  )

  (:action hammer-nail
    :parameters (?agent ?obj1 ?obj2)
    :precondition (and
      (nail-in ?agent ?obj1)
      (hammer ?obj1)
      (surface ?obj2)
    )
    :effect (and
      (welded ?agent ?obj1 ?obj2)
    )
  )

  (:action weld-predicate11s
    :parameters (?agent ?obj ?pred11a ?pred11b)
    :precondition (and
      (nail-in ?agent ?obj)
      (welder ?obj)
      (piece ?pred11a)
      (piece ?pred11b)
    )
    :effect (and
      (welded ?agent ?pred11a ?pred11b)
    )
  )

  (:action place-welded-predicate11s-surface
    :parameters (?agent ?pred11a ?pred11b ?obj)
    :precondition (and
      (worker ?agent)
      (welded ?agent ?pred11a ?pred11b)
      (surface ?obj)
    )
    :effect (and
      (mounted ?pred11a ?pred11b ?obj)
    )
  )
)