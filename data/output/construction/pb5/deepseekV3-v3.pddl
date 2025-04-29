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
    (piece ?o - object)
    (surface ?o - object)
    (tool ?o - object)
    (drill ?o - object)
    (welder ?o - object)
    (hammer ?o - object)
    (can-use-tool ?o1 ?o2 - object)
    (available ?o - object)
    (mounted ?o1 ?o2 ?o3 - object)
    (welded ?o - object)
    (hole ?o - object)
    (holding ?o - object)
    (welded ?o1 ?o2 - object)
    (nailed ?o1 ?o2 ?o3 - object)
  )
  (:action pick-up-tool
    :parameters (?o1 ?o2 - object)
    :precondition (and (tool ?o2) (can-use-tool ?o1 ?o2))
    :effect (and (holding ?o2) (not (can-use-tool ?o1 ?o2)))
  )
  (:action weld-predicate11s
    :parameters (?o1 ?o2 - object ?p1 ?p2 - object)
    :precondition (and (holding ?o2) (piece ?p1) (piece ?p2))
    :effect (and (welded ?o1 ?o2) (not (holding ?o2)))
  )
  (:action hammer-nail
    :parameters (?o1 ?o2 ?o3 - object)
    :precondition (and (welded ?o1 ?o2) (surface ?o3))
    :effect (nailed ?o1 ?o2 ?o3)
  )
  (:action drill-hole
    :parameters (?o1 ?o2 ?o3 - object)
    :precondition (and (nailed ?o1 ?o2 ?o3) (drill ?o2))
    :effect (and (hole ?o3) (not (nailed ?o1 ?o2 ?o3)))
  )
  (:action place-welded-predicate11s-surface
    :parameters (?o ?p1 ?p2 ?o3 - object)
    :precondition (and (hole ?o3) (piece ?p1) (piece ?p2))
    :effect (and (mounted ?p1 ?p2 ?o3) (welded ?o) (not (hole ?o3)))
  )
)
```