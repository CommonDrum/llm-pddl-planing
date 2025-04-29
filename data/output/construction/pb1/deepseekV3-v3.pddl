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
    (hammer ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (available ?t - tool)
    (holding ?w - worker ?t - tool)
    (welded ?p1 - piece ?p2 - piece)
    (nailed ?s - surface)
    (holed ?s - surface)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
  )
  (:action pick-up-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and (worker ?w) (tool ?t) (available ?t) (hands-free ?w) (can-use-tool ?w ?t))
    :effect (and (not (available ?t)) (not (hands-free ?w)) (holding ?w ?t))
  )
  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and (worker ?w) (tool ?t) (holding ?w ?t))
    :effect (and (available ?t) (hands-free ?w) (not (holding ?w ?t)))
  )
  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 - piece ?p2 - piece)
    :precondition (and (worker ?w) (welder ?t) (holding ?w ?t) (piece ?p1) (piece ?p2))
    :effect (and (welded ?p1 ?p2))
  )
  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and (worker ?w) (hammer ?t) (holding ?w ?t) (surface ?s))
    :effect (and (nailed ?s))
  )
  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and (worker ?w) (drill ?t) (holding ?w ?t) (surface ?s))
    :effect (and (holed ?s))
  )
  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and (worker ?w) (piece ?p1) (piece ?p2) (surface ?s) (welded ?p1 ?p2) (nailed ?s) (holed ?s) (hands-free ?w))
    :effect (and (mounted ?p1 ?p2 ?s))
  )
)
```