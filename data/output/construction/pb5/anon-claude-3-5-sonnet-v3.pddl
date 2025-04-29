(define (domain construction-site)
  (:requirements :strips :typing)

  (:predicates
    (predicate6 ?obj)
    (predicate7 ?obj)
    (predicate8 ?obj)
    (predicate9 ?obj)
    (predicate10 ?obj)
    (predicate11 ?obj)
    (predicate12 ?obj)
    (predicate13 ?obj)
    (predicate14 ?obj)
    (predicate4 ?obj1 ?obj2)
    (predicate5 ?obj1 ?obj2 ?obj3)
    (predicate3-connected ?obj1 ?predicate11c ?predicate11d ?obj2)
    (holding ?obj1 ?obj2)
    (welded-predicate11s ?obj1 ?obj2 ?predicate11a ?predicate11b)
    (predicate9ed ?obj1 ?obj2 ?obj3)
    (predicate10ed ?obj1 ?obj2 ?obj3)
  )

  (:action pick-up-predicate7
    :parameters (?obj1 ?obj2)
    :precondition (and
      (predicate6 ?obj1)
      (predicate7 ?obj2)
      (predicate4 ?obj1 ?obj2)
      (predicate14 ?obj2)
    )
    :effect (and
      (holding ?obj1 ?obj2)
    )
  )

  (:action weld-predicate11s
    :parameters (?obj1 ?obj2 ?predicate11a ?predicate11b)
    :precondition (and
      (holding ?obj1 ?obj2)
      (predicate11 ?predicate11a)
      (predicate11 ?predicate11b)
    )
    :effect (and
      (welded-predicate11s ?obj1 ?obj2 ?predicate11a ?predicate11b)
    )
  )

  (:action predicate9-nail
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (predicate12 ?obj3)
      (predicate9 ?obj2)
    )
    :effect (and
      (predicate9ed ?obj1 ?obj2 ?obj3)
    )
  )

  (:action predicate10-predicate1
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (predicate12 ?obj3)
      (predicate10 ?obj2)
      (predicate9ed ?obj1 ?obj2 ?obj3)
    )
    :effect (and
      (predicate10ed ?obj1 ?obj2 ?obj3)
    )
  )

  (:action place-predicate3-predicate11s-predicate12
    :parameters (?obj1 ?predicate11c ?predicate11d ?obj2)
    :precondition (and
      (predicate6 ?obj1)
      (predicate11 ?predicate11c)
      (predicate11 ?predicate11d)
      (predicate12 ?obj2)
      (predicate10ed ?obj1 ?obj2 ?obj2)
    )
    :effect (and
      (predicate5 ?predicate11c ?predicate11d ?obj2)
    )
  )
)