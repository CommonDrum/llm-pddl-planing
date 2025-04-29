(define (domain construction-site)
  (:requirements :strips :typing)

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
    (holding ?agent ?obj)
  )

  (:action pick-up-tool
    :parameters (?agent ?obj)
    :precondition (and
      (worker ?agent)
      (tool ?obj)
      (available ?obj)
      (can-use-tool ?agent ?obj)
      (not (exists (?x) (holding ?agent ?x)))
    )
    :effect (and
      (holding ?agent ?obj)
    )
  )

  (:action drop-tool
    :parameters (?agent ?obj)
    :precondition (and
      (worker ?agent)
      (holding ?agent ?obj)
    )
    :effect (and
      (not (holding ?agent ?obj))
    )
  )

  (:action drill-hole
    :parameters (?agent ?obj ?surface)
    :precondition (and
      (worker ?agent)
      (holding ?agent ?obj)
      (drill ?obj)
      (surface ?surface)
    )
    :effect (and
      (hole ?agent ?obj ?surface)
    )
  )

  (:action hammer-nail
    :parameters (?agent ?obj ?surface)
    :precondition (and
      (worker ?agent)
      (holding ?agent ?obj)
      (hammer ?obj)
      (surface ?surface)
    )
    :effect (and
      (nail-in ?obj ?surface)
    )
  )

  (:action weld-predicate11s
    :parameters (?agent ?obj ?predicate11a ?predicate11b)
    :precondition (and
      (worker ?agent)
      (holding ?agent ?obj)
      (welder ?obj)
      (piece ?predicate11a)
      (piece ?predicate11b)
    )
    :effect (and
      (welded ?agent ?predicate11a ?predicate11b)
    )
  )

  (:action place-welded-predicate11s-surface
    :parameters (?agent ?predicate11a ?predicate11b ?surface)
    :precondition (and
      (worker ?agent)
      (hands-free ?agent)
      (welded ?agent ?predicate11a ?predicate11b)
      (surface ?surface)
    )
    :effect (and
      (mounted ?predicate11a ?predicate11b ?surface)
    )
  )
)