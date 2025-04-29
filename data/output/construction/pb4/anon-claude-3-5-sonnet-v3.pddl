(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    object
  )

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
  )

  (:action pick-up-predicate7
    :parameters (?agent ?obj)
    :precondition (and
      (predicate6 ?agent)
      (predicate7 ?obj)
      (predicate4 ?agent ?obj)
      (predicate14 ?obj)
    )
    :effect (and
      (not (predicate7 ?obj))
      (predicate2 ?agent ?obj)
    )
  )

  (:action predicate10-predicate1
    :parameters (?agent ?obj1 ?obj2)
    :precondition (and
      (predicate2 ?agent ?obj1)
      (predicate10 ?obj1)
      (predicate12 ?obj2)
    )
    :effect (and
      (predicate1 ?agent ?obj1 ?obj2)
    )
  )

  (:action predicate9-nail
    :parameters (?agent ?obj1 ?obj2)
    :precondition (and
      (predicate2 ?agent ?obj1)
      (predicate9 ?obj1)
      (predicate12 ?obj2)
    )
    :effect (and
      (predicate3 ?agent ?obj1 ?obj2)
    )
  )

  (:action weld-predicate11s
    :parameters (?agent ?obj ?pred11a ?pred11b)
    :precondition (and
      (predicate2 ?agent ?obj)
      (predicate8 ?obj)
      (predicate11 ?pred11a)
      (predicate11 ?pred11b)
    )
    :effect (and
      (predicate3 ?agent ?pred11a ?pred11b)
    )
  )

  (:action place-predicate3-predicate11s-predicate12
    :parameters (?agent ?pred11a ?pred11b ?obj)
    :precondition (and
      (predicate6 ?agent)
      (predicate3 ?agent ?pred11a ?pred11b)
      (predicate12 ?obj)
    )
    :effect (and
      (predicate5 ?pred11a ?pred11b ?obj)
    )
  )
)