(define (domain logistics-domain)
  (:requirements :strips :typing :equality)
  
  (:types
    type4 type5 type6 type7 type9 type10 - object
  )

  (:predicates
    (predicate1 ?obj1 ?obj2)
    (predicate2 ?obj1 ?obj2)
    (predicate5 ?obj)
    (predicate6 ?obj)
  )

  (:action action1
    :parameters (?obj1 ?from ?to)
    :precondition (and
      (predicate1 ?obj1 ?from)
    )
    :effect (and
      (not (predicate1 ?obj1 ?from))
      (predicate1 ?obj1 ?to)
    )
  )

  (:action action2
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (predicate1 ?obj2 ?loc)
      (predicate2 ?obj2 ?obj3)
    )
    :effect (and
      (predicate2 ?obj2 ?obj3)
    )
  )

  (:action action3
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (predicate1 ?obj2 ?loc)
      (predicate2 ?obj2 ?obj3)
    )
    :effect (and
      (predicate2 ?obj2 ?obj3)
    )
  )

  (:action action4
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (predicate1 ?obj2 ?loc)
      (predicate1 ?obj3 ?loc)
    )
    :effect (and
      (predicate1 ?obj2 ?loc)
    )
  )

  (:action action5
    :parameters (?obj1 ?obj2 ?obj3 ?loc)
    :precondition (and
      (predicate1 ?obj2 ?loc)
      (predicate1 ?obj3 ?loc)
      (predicate5 ?obj1)
    )
    :effect (and
      (predicate1 ?obj2 ?loc)
    )
  )
)