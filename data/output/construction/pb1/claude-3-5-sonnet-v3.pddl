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
    (holding ?obj1 ?obj2)
  )

  (:action pick-up-tool
    :parameters (?obj1 ?obj2)
    :precondition (and
      (tool ?obj2)
      (worker ?obj1)
      (can-use-tool ?obj1 ?obj2)
      (not (holding ?obj1 ?obj2))
    )
    :effect (and
      (holding ?obj1 ?obj2)
    )
  )

  (:action weld-predicate11s
    :parameters (?obj1 ?obj2 ?p11a ?p11b)
    :precondition (and
      (holding ?obj1 ?obj2)
      (available ?obj2)
    )
    :effect (and
      (piece ?p11a)
      (piece ?p11b)
    )
  )

  (:action hammer-nail
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (hammer ?obj2)
      (surface ?obj3)
    )
    :effect (and
      (hole ?obj1 ?obj2 ?obj3)
    )
  )

  (:action drill-hole
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (drill ?obj2)
      (hole ?obj1 ?obj2 ?obj3)
    )
    :effect (and
      (nail-in ?obj1 ?obj3)
    )
  )

  (:action drop-tool
    :parameters (?obj1 ?obj2)
    :precondition (and
      (holding ?obj1 ?obj2)
    )
    :effect (and
      (not (holding ?obj1 ?obj2))
    )
  )

  (:action place-welded-predicate11s-surface
    :parameters (?obj1 ?p11a ?p11b ?obj3)
    :precondition (and
      (piece ?p11a)
      (piece ?p11b)
      (surface ?obj3)
      (hands-free ?obj1)
    )
    :effect (and
      (mounted ?p11a ?p11b ?obj3)
    )
  )
)