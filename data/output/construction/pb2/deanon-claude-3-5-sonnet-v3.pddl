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
    (hole1 ?obj)
    (hole2 ?obj)
    (hands-free ?obj)
    (available ?obj)
    (holds ?obj1 ?obj2)
  )

  (:action pick-up-tool
    :parameters (?agent ?obj)
    :precondition (and
      (worker ?agent)
      (tool ?obj)
      (can-use-tool ?agent ?obj)
    )
    :effect (and
      (nail-in ?agent ?obj)
    )
  )

  (:action weld-hole1s
    :parameters (?agent ?obj ?pred11a ?pred11b)
    :precondition (and
      (nail-in ?agent ?obj)
      (hole1 ?pred11a)
      (hole1 ?pred11b)
    )
    :effect (and
      (welded ?agent ?pred11a ?pred11b)
    )
  )

  (:action drill-hole
    :parameters (?agent ?obj ?pred12)
    :precondition (and
      (nail-in ?agent ?obj)
      (drill ?obj)
      (hole2 ?pred12)
    )
    :effect (and
      (hole ?agent ?obj ?pred12)
    )
  )

  (:action hammer-nail
    :parameters (?agent ?obj ?pred12)
    :precondition (and
      (holds ?agent ?obj)
      (hammer ?obj)
      (hole2 ?pred12)
    )
    :effect (and
      (hole ?agent ?obj ?pred12)
    )
  )

  (:action drop-tool
    :parameters (?agent ?obj)
    :precondition (and
      (nail-in ?agent ?obj)
    )
    :effect (and
      (not (nail-in ?agent ?obj))
    )
  )

  (:action place-welded-hole1s-hole2
    :parameters (?agent ?pred11a ?pred11b ?pred12)
    :precondition (and
      (welded ?agent ?pred11a ?pred11b)
      (hole2 ?pred12)
    )
    :effect (and
      (mounted ?pred11a ?pred11b ?pred12)
      (not (welded ?agent ?pred11a ?pred11b))
    )
  )
)