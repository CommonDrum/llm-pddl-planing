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
    (hole1 ?obj)
    (hole2 ?obj)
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
    :parameters (?agent ?obj ?hole2)
    :precondition (and
      (worker ?agent)
      (holding ?agent ?obj)
      (drill ?obj)
      (hole2 ?hole2)
    )
    :effect (and
      (hole ?agent ?obj ?hole2)
    )
  )

  (:action hammer-nail
    :parameters (?agent ?obj ?hole2)
    :precondition (and
      (worker ?agent)
      (holding ?agent ?obj)
      (hammer ?obj)
      (hole2 ?hole2)
    )
    :effect (and
      (nail-in ?obj ?hole2)
    )
  )

  (:action weld-hole1s
    :parameters (?agent ?obj ?hole1a ?hole1b)
    :precondition (and
      (worker ?agent)
      (holding ?agent ?obj)
      (welder ?obj)
      (hole1 ?hole1a)
      (hole1 ?hole1b)
    )
    :effect (and
      (welded ?agent ?hole1a ?hole1b)
    )
  )

  (:action place-welded-hole1s-hole2
    :parameters (?agent ?hole1a ?hole1b ?hole2)
    :precondition (and
      (worker ?agent)
      (hands-free ?agent)
      (welded ?agent ?hole1a ?hole1b)
      (hole2 ?hole2)
    )
    :effect (and
      (mounted ?hole1a ?hole1b ?hole2)
    )
  )
)