```pddl
(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    worker - agent
    tool - object
    drill - tool
    welder - tool
    hammer - tool
    piece - object
    surface - object
  )
  (:predicates
    (worker ?w - worker)
    (hands-free ?w - worker)
    (piece ?p - piece)
    (surface ?s - surface)
    (tool ?t - tool)
    (drill ?d - drill)
    (welder ?w - welder)
    (hammer ?h - hammer)
    (can-use-tool ?w - worker ?t - tool)
    (available ?t - tool)
    (holding ?w - worker ?t - tool)
    (hole-drilled ?s - surface)
    (nail-hammered ?s - surface)
    (welded ?p1 - piece ?p2 - piece)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
  )
  (:action pick-up-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and (worker ?w) (tool ?t) (hands-free ?w) (available ?t) (can-use-tool ?w ?t))
    :effect (and (not (hands-free ?w)) (not (available ?t)) (holding ?w ?t))
  )
  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and (worker ?w) (tool ?t) (holding ?w ?t))
    :effect (and (hands-free ?w) (available ?t) (not (holding ?w ?t)))
  )
  (:action drill-hole
    :parameters (?w - worker ?d - drill ?s - surface)
    :precondition (and (worker ?w) (drill ?d) (surface ?s) (holding ?w ?d))
    :effect (hole-drilled ?s)
  )
  (:action hammer-nail
    :parameters (?w - worker ?h - hammer ?s - surface)
    :precondition (and (worker ?w) (hammer ?h) (surface ?s) (holding ?w ?h))
    :effect (nail-hammered ?s)
  )
  (:action weld-pieces
    :parameters (?w - worker ?wel - welder ?p1 - piece ?p2 - piece)
    :precondition (and (worker ?w) (welder ?wel) (piece ?p1) (piece ?p2) (holding ?w ?wel))
    :effect (welded ?p1 ?p2)
  )
  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and (worker ?w) (piece ?p1) (piece ?p2) (surface ?s) (welded ?p1 ?p2) (hands-free ?w) (hole-drilled ?s) (nail-hammered ?s))
    :effect (mounted ?p1 ?p2 ?s)
  )
)
```