(define (domain construction-site)
  (:requirements :strips :typing)

  (:predicates
    (worker ?obj)
    (tool ?obj)
    (welder ?obj)
    (hammer ?obj)
    (drill ?obj)
    (piece ?obj)
    (surface ?obj)
    (hands-free ?obj)
    (available ?obj)
    (can-use-tool ?obj1 ?obj2)
    (mounted ?obj1 ?obj2 ?obj3)
    (welded-connected ?obj1 ?predicate11c ?predicate11d ?obj2)
    (holding ?obj1 ?obj2)
    (welded-predicate11s ?obj1 ?obj2 ?predicate11a ?predicate11b)
    (predicate9ed ?obj1 ?obj2 ?obj3)
    (predicate10ed ?obj1 ?obj2 ?obj3)
  )

  (:action pick-up-tool
    :parameters (?obj1 ?obj2)
    :precondition (and
      (worker ?obj1)
      (tool ?obj2)
      (can-use-tool ?obj1 ?obj2)
      (available ?obj2)
    )
    :effect (and
      (holding ?obj1 ?obj2)
    )
  )

  (:action weld-predicate11s
    :parameters (?obj1 ?obj2 ?predicate11a ?predicate11b)
    :precondition (and
      (holding ?obj1 ?obj2)
      (piece ?predicate11a)
      (piece ?predicate11b)
    )
    :effect (and
      (welded-predicate11s ?obj1 ?obj2 ?predicate11a ?predicate11b)
    )
  )

  (:action hammer-nail
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (surface ?obj3)
      (hammer ?obj2)
    )
    :effect (and
      (predicate9ed ?obj1 ?obj2 ?obj3)
    )
  )

  (:action drill-hole
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (surface ?obj3)
      (drill ?obj2)
      (predicate9ed ?obj1 ?obj2 ?obj3)
    )
    :effect (and
      (predicate10ed ?obj1 ?obj2 ?obj3)
    )
  )

  (:action place-welded-predicate11s-surface
    :parameters (?obj1 ?predicate11c ?predicate11d ?obj2)
    :precondition (and
      (worker ?obj1)
      (piece ?predicate11c)
      (piece ?predicate11d)
      (surface ?obj2)
      (predicate10ed ?obj1 ?obj2 ?obj2)
    )
    :effect (and
      (mounted ?predicate11c ?predicate11d ?obj2)
    )
  )
)