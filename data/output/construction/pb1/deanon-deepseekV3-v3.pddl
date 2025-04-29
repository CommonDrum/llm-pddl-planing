(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    object
    hole1a
    hole1b
  )
  (:predicates
    (worker ?o - object)
    (hands-free ?o - object)
    (hole1 ?o - object)
    (hole2 ?o - object)
    (tool ?o - object)
    (hammer ?o - object)
    (drill ?o - object)
    (welder ?o - object)
    (can-use-tool ?o1 - object ?o2 - object)
    (available ?o - object)
    (mounted ?o1 - object ?o2 - object ?o3 - object)
    (hole ?o1 - object ?o2 - object ?o3 - object)
    (welded ?o - object ?p11a - hole1a ?p11b - hole1b)
    (holding-tool ?o1 - object ?o2 - object)
  )
  (:action pick-up-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (tool ?o2) (can-use-tool ?o1 ?o2))
    :effect (and (holding-tool ?o1 ?o2) (not (tool ?o2)))
  (:action weld-hole1s
    :parameters (?o1 - object ?o2 - object ?p11a - hole1a ?p11b - hole1b)
    :precondition (and (holding-tool ?o1 ?o2) (hole1 ?o1) (hole1 ?o2))
    :effect (and (not (holding-tool ?o1 ?o2)) (tool ?o2))
  (:action hammer-nail
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (hammer ?o2) (hole2 ?o3))
    :effect (and (hole ?o1 ?o2 ?o3))
  (:action drill-hole
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (drill ?o2) (hole ?o1 ?o2 ?o3))
    :effect (and (mounted ?o1 ?o2 ?o3))
  (:action drop-tool
    :parameters (?o1 - object ?o2 - object)
    :precondition (holding-tool ?o1 ?o2)
    :effect (and (not (holding-tool ?o1 ?o2)) (tool ?o2))
  (:action place-welded-hole1s-hole2
    :parameters (?o1 - object ?p11a - hole1a ?p11b - hole1b ?o3 - object)
    :precondition (and (hole1 ?o1) (hole2 ?o3))
    :effect (and (welded ?o1 ?p11a ?p11b) (mounted ?o1 ?p11a ?o3))
)
