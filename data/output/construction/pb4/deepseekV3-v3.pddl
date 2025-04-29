```pddl
(define (domain construction-site)
  (:requirements :strips :typing)
  (:types
    worker - object
    piece - object
    surface - object
    tool - object
    hammer - tool
    welder - tool
    drill - tool
  )
  (:predicates
    (worker ?w - worker)
    (piece ?p - piece)
    (surface ?s - surface)
    (tool ?t - tool)
    (hammer ?h - hammer)
    (welder ?w - welder)
    (drill ?d - drill)
    (hands-free ?w - worker)
    (can-use-tool ?w - worker ?t - tool)
    (available ?t - tool)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
    (hole-drilled ?s - surface)
    (nailed ?s - surface)
    (welded ?p1 - piece ?p2 - piece)
  )
  (:action pick-up-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and (worker ?w) (tool ?t) (hands-free ?w) (available ?t) (can-use-tool ?w ?t))
    :effect (and (not (hands-free ?w)) (not (available ?t)))
  )
  (:action drill-hole
    :parameters (?w - worker ?d - drill ?s - surface)
    :precondition (and (worker ?w) (drill ?d) (surface ?s) (not (hands-free ?w)) (can-use-tool ?w ?d))
    :effect (and (hole-drilled ?s) (hands-free ?w) (available ?d))
  )
  (:action hammer-nail
    :parameters (?w - worker ?h - hammer ?s - surface)
    :precondition (and (worker ?w) (hammer ?h) (surface ?s) (not (hands-free ?w)) (can-use-tool ?w ?h))
    :effect (and (nailed ?s) (hands-free ?w) (available ?h))
  )
  (:action weld-pieces
    :parameters (?w - worker ?wel - welder ?p1 - piece ?p2 - piece)
    :precondition (and (worker ?w) (welder ?wel) (piece ?p1) (piece ?p2) (not (hands-free ?w)) (can-use-tool ?w ?wel))
    :effect (and (welded ?p1 ?p2) (hands-free ?w) (available ?wel))
  )
  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and (worker ?w) (piece ?p1) (piece ?p2) (surface ?s) (welded ?p1 ?p2) (hands-free ?w))
    :effect (and (mounted ?p1 ?p2 ?s) (not (welded ?p1 ?p2)))
  )
)
```