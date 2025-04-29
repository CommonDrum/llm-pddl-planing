(define (domain construction-site)
  (:requirements :strips :typing)

  (:predicates
    (predicate1 ?obj1 ?obj2 ?obj3)
    (predicate2 ?obj1 ?obj2)
    (predicate3 ?obj1 ?obj2 ?obj3)
    (predicate4 ?obj1 ?obj2)
    (predicate5 ?obj1 ?obj2 ?obj3)
    (predicate6 ?obj)
    (predicate7 ?obj)
    (predicate8 ?obj)
    (predicate9 ?obj)
    (predicate10 ?obj)
    (predicate11 ?obj)
    (predicate12 ?obj)
    (predicate13 ?obj)
    (predicate14 ?obj)
    (holding ?agent ?obj)
  )

  (:action pick-up-predicate7
    :parameters (?agent ?obj)
    :precondition (and
      (predicate6 ?agent)
      (predicate7 ?obj)
      (predicate14 ?obj)
      (predicate4 ?agent ?obj)
      (not (exists (?x) (holding ?agent ?x)))
    )
    :effect (and
      (holding ?agent ?obj)
    )
  )

  (:action drop-predicate7
    :parameters (?agent ?obj)
    :precondition (and
      (predicate6 ?agent)
      (holding ?agent ?obj)
    )
    :effect (and
      (not (holding ?agent ?obj))
    )
  )

  (:action predicate10-predicate1
    :parameters (?agent ?obj ?predicate12)
    :precondition (and
      (predicate6 ?agent)
      (holding ?agent ?obj)
      (predicate10 ?obj)
      (predicate12 ?predicate12)
    )
    :effect (and
      (predicate1 ?agent ?obj ?predicate12)
    )
  )

  (:action predicate9-nail
    :parameters (?agent ?obj ?predicate12)
    :precondition (and
      (predicate6 ?agent)
      (holding ?agent ?obj)
      (predicate9 ?obj)
      (predicate12 ?predicate12)
    )
    :effect (and
      (predicate2 ?obj ?predicate12)
    )
  )

  (:action weld-predicate11s
    :parameters (?agent ?obj ?predicate11a ?predicate11b)
    :precondition (and
      (predicate6 ?agent)
      (holding ?agent ?obj)
      (predicate8 ?obj)
      (predicate11 ?predicate11a)
      (predicate11 ?predicate11b)
    )
    :effect (and
      (predicate3 ?agent ?predicate11a ?predicate11b)
    )
  )

  (:action place-predicate3-predicate11s-predicate12
    :parameters (?agent ?predicate11a ?predicate11b ?predicate12)
    :precondition (and
      (predicate6 ?agent)
      (predicate13 ?agent)
      (predicate3 ?agent ?predicate11a ?predicate11b)
      (predicate12 ?predicate12)
    )
    :effect (and
      (predicate5 ?predicate11a ?predicate11b ?predicate12)
    )
  )
)