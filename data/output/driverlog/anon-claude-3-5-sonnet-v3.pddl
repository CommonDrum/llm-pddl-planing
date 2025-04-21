(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object
  )

  (:predicates
    (predicate1 ?obj1)
    (predicate2 ?obj1)
    (predicate3 ?obj1)
    (predicate4 ?obj1)
    (predicate5 ?obj1 ?obj2)
    (predicate8 ?obj1 ?obj2)
    (predicate9 ?obj1 ?obj2)
    (predicate10 ?obj1)
  )

  (:action action1
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (predicate1 ?obj1)
      (predicate3 ?obj3)
    )
    :effect (and)
  )

  (:action action2
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (predicate3 ?obj3)
    )
    :effect (and)
  )

  (:action action3
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (predicate4 ?obj1)
      (predicate3 ?obj3)
    )
    :effect (and)
  )

  (:action action4
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (predicate3 ?obj3)
    )
    :effect (and)
  )

  (:action action5
    :parameters (?obj1 ?obj2 ?obj3 ?obj4)
    :precondition (and
      (predicate3 ?obj2)
      (predicate3 ?obj3)
    )
    :effect (and)
  )

  (:action action6
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
      (predicate4 ?obj1)
      (predicate3 ?obj2)
      (predicate3 ?obj3)
      (or
        (predicate8 ?obj2 ?obj3)
        (predicate9 ?obj2 ?obj3)
      )
    )
    :effect (and)
  )
)