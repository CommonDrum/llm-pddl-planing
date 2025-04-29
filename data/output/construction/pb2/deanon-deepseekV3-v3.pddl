```pddl
(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    object
    hole1c - object
    hole1d - object
    hole1a - object
    hole1b - object
  )
  (:predicates
    (worker ?o - object)
    (hands-free ?o - object)
    (holds ?o1 - object ?o2 - object)
    (hole1 ?o - object)
    (hole2 ?o - object)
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
  (:action weld-hole1s
    :parameters (?o1 - object ?o2 - object ?p11c - hole1c ?p11d - hole1d)
    :precondition (and (holds ?o1 ?o2) (hole1 ?p11c) (hole1 ?p11d))
    :effect (and (hole ?o1 ?o2 ?p11c) (hole ?o1 ?o2 ?p11d))
  )
  (:action drill-hole
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (drill ?o2) (hole ?o1 ?o2 ?o3) (hole2 ?o3))
    :effect (and (mounted ?o1 ?o2 ?o3))
  )
  (:action hammer-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (hammer ?o2) (holds ?o1 ?o2) (hole2 ?o3))
    :effect (and (mounted ?o1 ?o2 ?o3))
  )
  (:action drop-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (holds ?o1 ?o2)
    :effect (and (not (holds ?o1 ?o2)) (tool ?o2))
  )
  (:action place-welded-hole1s-hole2
    :parameters (?o1 - object ?p11c - hole1c ?p11d - hole1d ?o3 - object)
    :precondition (and (hole ?o1 ?p11c ?o3) (hole ?o1 ?p11d ?o3) (hole2 ?o3))
    :effect (and (welded ?o1 ?p11c ?p11d))
  )
)
```