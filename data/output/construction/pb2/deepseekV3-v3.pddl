```pddl
(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    worker - object
    piece - object
    surface - object
    tool - object
    hammer - tool
    drill - tool
    welder - tool
    multitool - tool
  )
  (:predicates
    (worker ?w - worker)
    (piece ?p - piece)
    (surface ?s - surface)
    (tool ?t - tool)
    (hammer ?h - hammer)
    (drill ?d - drill)
    (welder ?w - welder)
    (multitool ?m - multitool)
    (hands-free ?w - worker)
    (holds ?w - worker ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (available ?t - tool)
    (welded ?p1 - piece ?p2 - piece)
    (hole-drilled ?s - surface)
    (nailed ?s - surface)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
  )
  (:action pick-up-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and (worker ?w) (tool ?t) (available ?t) (hands-free ?w) (can-use-tool ?w ?t))
    :effect (and (holds ?w ?t) (not (available ?t)) (not (hands-free ?w)))
  )
  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and (worker ?w) (tool ?t) (holds ?w ?t))
    :effect (and (available ?t) (hands-free ?w) (not (holds ?w ?t)))
  )
  (:action weld-pieces
    :parameters (?w - worker ?t - welder ?p1 - piece ?p2 - piece)
    :precondition (and (worker ?w) (welder ?t) (piece ?p1) (piece ?p2) (holds ?w ?t))
    :effect (and (welded ?p1 ?p2))
  )
  (:action drill-hole
    :parameters (?w - worker ?t - drill ?s - surface)
    :precondition (and (worker ?w) (drill ?t) (surface ?s) (holds ?w ?t))
    :effect (and (hole-drilled ?s))
  )
  (:action hammer-nail
    :parameters (?w - worker ?h - hammer ?s - surface)
    :precondition (and (worker ?w) (hammer ?h) (surface ?s) (holds ?w ?h))
    :effect (and (nailed ?s))
  )
  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and (worker ?w) (piece ?p1) (piece ?p2) (surface ?s) (welded ?p1 ?p2) (hole-drilled ?s) (nailed ?s) (hands-free ?w))
    :effect (and (mounted ?p1 ?p2 ?s))
  )
)
```