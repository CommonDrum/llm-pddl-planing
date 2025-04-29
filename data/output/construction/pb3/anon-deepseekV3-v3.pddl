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
    (predicate4 ?o1 - object ?o2 - object)
    (predicate14 ?o - object)
    (predicate5 ?o1 - object ?o2 - object ?o3 - object)
    (predicate1 ?o1 - object ?o2 - object ?o3 - object)
    (predicate3 ?o1 - object ?o2 - object ?o3 - object ?o4 - object)
    (holding ?o1 - object ?o2 - object)
  )
  (:action pick-up-predicate7
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (predicate7 ?o2) (not (holding ?o1 ?o2)))
    :effect (and (holding ?o1 ?o2) (not (predicate7 ?o2)))
  (:action drop-predicate7
    :parameters (?o1 - object ?o2 - object)
    :precondition (holding ?o1 ?o2)
    :effect (and (predicate7 ?o2) (not (holding ?o1 ?o2)))
  (:action predicate10-predicate1
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (holding ?o1 ?o2) (predicate10 ?o2) (predicate12 ?o3))
    :effect (predicate1 ?o1 ?o2 ?o3))
  (:action predicate9-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (holding ?o1 ?o2) (predicate9 ?o2) (predicate12 ?o3))
    :effect (predicate1 ?o1 ?o2 ?o3))
  (:action weld-predicate11s
    :parameters (?o1 - object ?o2 - object ?o3 - predicate11c ?o4 - predicate11d)
    :precondition (and (holding ?o1 ?o2) (predicate8 ?o2))
    :effect (and (predicate11 ?o3) (predicate11 ?o4)))
  (:action place-predicate3-predicate11s-predicate12
    :parameters (?o1 - object ?o2 - predicate11c ?o3 - predicate11d ?o4 - object)
    :precondition (and (predicate11 ?o2) (predicate11 ?o3) (predicate12 ?o4))
    :effect (and (predicate3 ?o1 ?o2 ?o3 ?o4) (predicate5 ?o2 ?o3 ?o4)))
```