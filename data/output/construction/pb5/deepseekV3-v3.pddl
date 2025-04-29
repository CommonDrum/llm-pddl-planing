```pddl
(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    worker - agent
    tool - object
    multitool - tool
    piece - object
    surface - object
  )
  (:predicates
    (worker ?w - worker)
    (hands-free ?w - worker)
    (piece ?p - piece)
    (surface ?s - surface)
    (tool ?t - tool)
    (drill ?t - multitool)
    (welder ?t - multitool)
    (hammer ?t - multitool)
    (can-use-tool ?w - worker ?t - multitool)
    (available ?t - multitool)
    (welded ?p1 - piece ?p2 - piece)
    (hole-drilled ?s - surface)
    (nailed ?s - surface)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
  )
  (:action pick-up-tool
    :parameters (?w - worker ?t - multitool)
    :precondition (and (worker ?w) (hands-free ?w) (available ?t) (can-use-tool ?w ?t))
    :effect (and (not (hands-free ?w)) (not (available ?t)))
  (:action weld-pieces
    :parameters (?w - worker ?t - multitool ?p1 - piece ?p2 - piece)
    :precondition (and (worker ?w) (welder ?t) (piece ?p1) (piece ?p2) (not (hands-free ?w)) (can-use-tool ?w ?t))
    :effect (and (welded ?p1 ?p2)))
  (:action hammer-nail
    :parameters (?w - worker ?t - multitool ?s - surface)
    :precondition (and (worker ?w) (hammer ?t) (surface ?s) (not (hands-free ?w)) (can-use-tool ?w ?t))
    :effect (and (nailed ?s)))
  (:action drill-hole
    :parameters (?w - worker ?t - multitool ?s - surface)
    :precondition (and (worker ?w) (drill ?t) (surface ?s) (not (hands-free ?w)) (can-use-tool ?w ?t))
    :effect (and (hole-drilled ?s)))
  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and (worker ?w) (welded ?p1 ?p2) (surface ?s) (hands-free ?w) (or (hole-drilled ?s) (nailed ?s)))
    :effect (and (mounted ?p1 ?p2 ?s) (hands-free ?w)))
)
```