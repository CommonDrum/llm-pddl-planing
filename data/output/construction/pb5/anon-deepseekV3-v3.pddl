```pddl
(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    object
    predicate11c - object
    predicate11d - object
    predicate11a - object
    predicate11b - object
  )
  (:predicates
    (predicate6 ?o - object)
    (predicate13 ?o - object)
    (predicate11 ?o - object)
    (predicate12 ?o - object)
    (predicate7 ?o - object)
    (predicate10 ?o - object)
    (predicate8 ?o - object)
    (predicate9 ?o - object)
    (predicate4 ?o1 ?o2 - object)
    (predicate14 ?o - object)
    (predicate5 ?o1 ?o2 ?o3 - object)
    (predicate3 ?o - object)
    (predicate1 ?o - object)
    (holding ?o - object)
    (welded ?o1 ?o2 - object)
    (nailed ?o1 ?o2 ?o3 - object)
  )
  (:action pick-up-predicate7
    :parameters (?o1 ?o2 - object)
    :precondition (and (predicate7 ?o2) (predicate4 ?o1 ?o2))
    :effect (and (holding ?o2) (not (predicate4 ?o1 ?o2)))
  )
  (:action weld-predicate11s
    :parameters (?o1 ?o2 - object ?p1 ?p2 - object)
    :precondition (and (holding ?o2) (predicate11 ?p1) (predicate11 ?p2))
    :effect (and (welded ?o1 ?o2) (not (holding ?o2)))
  )
  (:action predicate9-nail
    :parameters (?o1 ?o2 ?o3 - object)
    :precondition (and (welded ?o1 ?o2) (predicate12 ?o3))
    :effect (nailed ?o1 ?o2 ?o3)
  )
  (:action predicate10-predicate1
    :parameters (?o1 ?o2 ?o3 - object)
    :precondition (and (nailed ?o1 ?o2 ?o3) (predicate10 ?o2))
    :effect (and (predicate1 ?o3) (not (nailed ?o1 ?o2 ?o3)))
  )
  (:action place-predicate3-predicate11s-predicate12
    :parameters (?o ?p1 ?p2 ?o3 - object)
    :precondition (and (predicate1 ?o3) (predicate11 ?p1) (predicate11 ?p2))
    :effect (and (predicate5 ?p1 ?p2 ?o3) (predicate3 ?o) (not (predicate1 ?o3)))
  )
)
```