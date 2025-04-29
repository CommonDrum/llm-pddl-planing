(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    object
    predicate11a
    predicate11b
  )
  (:predicates
    (worker ?o - object)
    (hands-free ?o - object)
    (piece ?o - object)
    (surface ?o - object)
    (tool ?o - object)
    (hammer ?o - object)
    (drill ?o - object)
    (welder ?o - object)
    (can-use-tool ?o1 - object ?o2 - object)
    (available ?o - object)
    (mounted ?o1 - object ?o2 - object ?o3 - object)
    (hole ?o1 - object ?o2 - object ?o3 - object)
    (welded ?o - object ?p11a - predicate11a ?p11b - predicate11b)
    (holding-tool ?o1 - object ?o2 - object)
  )
  (:action pick-up-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (tool ?o2) (can-use-tool ?o1 ?o2))
    :effect (and (holding-tool ?o1 ?o2) (not (tool ?o2)))
  (:action weld-predicate11s
    :parameters (?o1 - object ?o2 - object ?p11a - predicate11a ?p11b - predicate11b)
    :precondition (and (holding-tool ?o1 ?o2) (piece ?o1) (piece ?o2))
    :effect (and (not (holding-tool ?o1 ?o2)) (tool ?o2))
  (:action hammer-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (hammer ?o2) (surface ?o3))
    :effect (and (hole ?o1 ?o2 ?o3))
  (:action drill-hole
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (drill ?o2) (hole ?o1 ?o2 ?o3))
    :effect (and (mounted ?o1 ?o2 ?o3))
  (:action drop-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (holding-tool ?o1 ?o2)
    :effect (and (not (holding-tool ?o1 ?o2)) (tool ?o2))
  (:action place-welded-predicate11s-surface
    :parameters (?o1 - object ?p11a - predicate11a ?p11b - predicate11b ?o3 - object)
    :precondition (and (piece ?o1) (surface ?o3))
    :effect (and (welded ?o1 ?p11a ?p11b) (mounted ?o1 ?p11a ?o3))
)
