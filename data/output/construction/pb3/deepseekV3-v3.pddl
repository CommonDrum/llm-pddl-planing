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
    (can-use-tool ?o1 - object ?o2 - object)
    (available ?o - object)
    (mounted ?o1 - object ?o2 - object ?o3 - object)
    (hole ?o1 - object ?o2 - object ?o3 - object)
    (welded ?o1 - object ?o2 - object ?o3 - object ?o4 - object)
    (holding ?o1 - object ?o2 - object)
  )
  (:action pick-up-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (tool ?o2) (not (holding ?o1 ?o2)))
    :effect (and (holding ?o1 ?o2) (not (tool ?o2)))
  (:action drop-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (holding ?o1 ?o2)
    :effect (and (tool ?o2) (not (holding ?o1 ?o2)))
  (:action drill-hole
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (holding ?o1 ?o2) (drill ?o2) (surface ?o3))
    :effect (hole ?o1 ?o2 ?o3))
  (:action hammer-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (holding ?o1 ?o2) (hammer ?o2) (surface ?o3))
    :effect (hole ?o1 ?o2 ?o3))
  (:action weld-predicate11s
    :parameters (?o1 - object ?o2 - object ?o3 - predicate11c ?o4 - predicate11d)
    :precondition (and (holding ?o1 ?o2) (welder ?o2))
    :effect (and (piece ?o3) (piece ?o4)))
  (:action place-welded-predicate11s-surface
    :parameters (?o1 - object ?o2 - predicate11c ?o3 - predicate11d ?o4 - object)
    :precondition (and (piece ?o2) (piece ?o3) (surface ?o4))
    :effect (and (welded ?o1 ?o2 ?o3 ?o4) (mounted ?o2 ?o3 ?o4)))
```