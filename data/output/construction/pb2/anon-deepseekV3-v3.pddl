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
    (holds ?o1 - object ?o2 - object)
    (predicate11 ?o - object)
    (predicate12 ?o - object)
    (predicate7 ?o - object)
    (predicate10 ?o - object)
    (predicate8 ?o - object)
    (predicate9 ?o - object)
    (predicate4 ?o1 - object ?o2 - object)
    (predicate14 ?o - object)
    (predicate5 ?o1 - object ?o2 - object ?o3 - object)
    (predicate1 ?o1 - object ?o2 - object ?o3 - object)
    (predicate3 ?o1 - object ?o2 - object ?o3 - object)
  )
  (:action pick-up-predicate7
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (predicate7 ?o2) (predicate4 ?o1 ?o2))
    :effect (and (not (predicate7 ?o2)) (holds ?o1 ?o2))
  )
  (:action weld-predicate11s
    :parameters (?o1 - object ?o2 - object ?p11c - predicate11c ?p11d - predicate11d)
    :precondition (and (holds ?o1 ?o2) (predicate11 ?p11c) (predicate11 ?p11d))
    :effect (and (predicate1 ?o1 ?o2 ?p11c) (predicate1 ?o1 ?o2 ?p11d))
  )
  (:action predicate10-predicate1
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate10 ?o2) (predicate1 ?o1 ?o2 ?o3) (predicate12 ?o3))
    :effect (and (predicate5 ?o1 ?o2 ?o3))
  )
  (:action predicate9-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate9 ?o2) (holds ?o1 ?o2) (predicate12 ?o3))
    :effect (and (predicate5 ?o1 ?o2 ?o3))
  )
  (:action drop-predicate7
    :parameters (?o1 - object ?o2 - object)
    :precondition (holds ?o1 ?o2)
    :effect (and (not (holds ?o1 ?o2)) (predicate7 ?o2))
  )
  (:action place-predicate3-predicate11s-predicate12
    :parameters (?o1 - object ?p11c - predicate11c ?p11d - predicate11d ?o3 - object)
    :precondition (and (predicate1 ?o1 ?p11c ?o3) (predicate1 ?o1 ?p11d ?o3) (predicate12 ?o3))
    :effect (and (predicate3 ?o1 ?p11c ?p11d))
  )
)
```