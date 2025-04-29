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
    (holding ?obj1 ?obj2)
  )

  (:action pick-up-predicate7
    :parameters (?obj1 ?obj2)
    :precondition (and
      (predicate7 ?obj2)
      (predicate6 ?obj1)
      (predicate4 ?obj1 ?obj2)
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
      (predicate14 ?obj2)
    )
    :effect (and
      (predicate11 ?p11a)
      (predicate11 ?p11b)
    )
  )

  (:action predicate9-nail
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (predicate9 ?obj2)
      (predicate12 ?obj3)
    )
    :effect (and
      (predicate1 ?obj1 ?obj2 ?obj3)
    )
  )

  (:action predicate10-predicate1
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (holding ?obj1 ?obj2)
      (predicate10 ?obj2)
      (predicate1 ?obj1 ?obj2 ?obj3)
    )
    :effect (and
      (predicate2 ?obj1 ?obj3)
    )
  )

  (:action drop-predicate7
    :parameters (?obj1 ?obj2)
    :precondition (and
      (holding ?obj1 ?obj2)
    )
    :effect (and
      (not (holding ?obj1 ?obj2))
    )
  )

  (:action place-predicate3-predicate11s-predicate12
    :parameters (?obj1 ?p11a ?p11b ?obj3)
    :precondition (and
      (predicate11 ?p11a)
      (predicate11 ?p11b)
      (predicate12 ?obj3)
      (predicate13 ?obj1)
    )
    :effect (and
      (predicate5 ?p11a ?p11b ?obj3)
    )
  )
)