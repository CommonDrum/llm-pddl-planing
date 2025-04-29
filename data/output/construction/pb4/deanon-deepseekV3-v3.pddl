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
    (welded ?o1 - object ?o2 - object ?o3 - object ?o4 - object)
  )
  (:action pick-up-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (tool ?o2) (can-use-tool ?o1 ?o2))
    :effect (and (not (tool ?o2)) (drill ?o2))
  )
  (:action drill-hole
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (drill ?o2) (hole2 ?o3))
    :effect (and (hole ?o1 ?o2 ?o3) (not (drill ?o2)))
  )
  (:action hammer-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (hammer ?o2) (hole2 ?o3))
    :effect (mounted ?o1 ?o2 ?o3)
  )
  (:action weld-hole1s
    :parameters (?o1 - object ?o2 - object ?o3 - hole1c ?o4 - hole1d)
    :precondition (and (hole1 ?o3) (hole1 ?o4))
    :effect (and (welded ?o1 ?o2 ?o3 ?o4))
  )
  (:action place-welded-hole1s-hole2
    :parameters (?o1 - object ?o2 - hole1c ?o3 - hole1d ?o4 - object)
    :precondition (and (welded ?o1 ?o2 ?o3 ?o4) (hole2 ?o4))
    :effect (mounted ?o2 ?o3 ?o4)
  )
)
```