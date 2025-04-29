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
    (holds ?obj1 ?obj2)
  )

  (:action pick-up-predicate7
    :parameters (?agent ?obj)
    :precondition (and
      (predicate6 ?agent)
      (predicate7 ?obj)
      (predicate4 ?agent ?obj)
    )
    :effect (and
      (predicate2 ?agent ?obj)
    )
  )

  (:action weld-predicate11s
    :parameters (?agent ?obj ?pred11a ?pred11b)
    :precondition (and
      (predicate2 ?agent ?obj)
      (predicate11 ?pred11a)
      (predicate11 ?pred11b)
    )
    :effect (and
      (predicate3 ?agent ?pred11a ?pred11b)
    )
  )

  (:action predicate10-predicate1
    :parameters (?agent ?obj ?pred12)
    :precondition (and
      (predicate2 ?agent ?obj)
      (predicate10 ?obj)
      (predicate12 ?pred12)
    )
    :effect (and
      (predicate1 ?agent ?obj ?pred12)
    )
  )

  (:action predicate9-nail
    :parameters (?agent ?obj ?pred12)
    :precondition (and
      (holds ?agent ?obj)
      (predicate9 ?obj)
      (predicate12 ?pred12)
    )
    :effect (and
      (predicate1 ?agent ?obj ?pred12)
    )
  )

  (:action drop-predicate7
    :parameters (?agent ?obj)
    :precondition (and
      (predicate2 ?agent ?obj)
    )
    :effect (and
      (not (predicate2 ?agent ?obj))
    )
  )

  (:action place-predicate3-predicate11s-predicate12
    :parameters (?agent ?pred11a ?pred11b ?pred12)
    :precondition (and
      (predicate3 ?agent ?pred11a ?pred11b)
      (predicate12 ?pred12)
    )
    :effect (and
      (predicate5 ?pred11a ?pred11b ?pred12)
      (not (predicate3 ?agent ?pred11a ?pred11b))
    )
  )
)