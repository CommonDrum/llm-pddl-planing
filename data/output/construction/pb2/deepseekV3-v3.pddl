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
    (worker ?o - object)
    (hands-free ?o - object)
    (holds ?o1 - object ?o2 - object)
    (piece ?o - object)
    (surface ?o - object)
    (tool ?o - object)
    (drill ?o - object)
    (welder ?o - object)
    (hammer ?o - object)
    (can-use-tool ?o1 - object ?o2 - object)
    (available ?o - object)
    (mounted ?o1 - object ?o2 - object ?o3 - object)
    (hole ?o1 - object ?o2 - object ?o3 - object)
    (welded ?o1 - object ?o2 - object ?o3 - object)
  )
  (:action pick-up-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (tool ?o2) (can-use-tool ?o1 ?o2))
    :effect (and (not (tool ?o2)) (holds ?o1 ?o2))
  )
  (:action weld-predicate11s
    :parameters (?o1 - object ?o2 - object ?p11c - predicate11c ?p11d - predicate11d)
    :precondition (and (holds ?o1 ?o2) (piece ?p11c) (piece ?p11d))
    :effect (and (hole ?o1 ?o2 ?p11c) (hole ?o1 ?o2 ?p11d))
  )
  (:action drill-hole
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (drill ?o2) (hole ?o1 ?o2 ?o3) (surface ?o3))
    :effect (and (mounted ?o1 ?o2 ?o3))
  )
  (:action hammer-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (hammer ?o2) (holds ?o1 ?o2) (surface ?o3))
    :effect (and (mounted ?o1 ?o2 ?o3))
  )
  (:action drop-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (holds ?o1 ?o2)
    :effect (and (not (holds ?o1 ?o2)) (tool ?o2))
  )
  (:action place-welded-predicate11s-surface
    :parameters (?o1 - object ?p11c - predicate11c ?p11d - predicate11d ?o3 - object)
    :precondition (and (hole ?o1 ?p11c ?o3) (hole ?o1 ?p11d ?o3) (surface ?o3))
    :effect (and (welded ?o1 ?p11c ?p11d))
  )
)
```