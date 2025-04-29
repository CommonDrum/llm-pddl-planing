(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    worker
    tool
    piece
    surface
  )

  (:predicates
    (hands-free ?w - worker)
    (available ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (holding-tool ?w - worker ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (hammer ?t - tool)
    (welded ?p1 - piece ?p2 - piece)
    (drilled ?s - surface)
    (nailed ?s - surface)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
  )

  (:action pick-up-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (hands-free ?w)
      (available ?t)
      (can-use-tool ?w ?t)
    )
    :effect (and
      (not (hands-free ?w))
      (not (available ?t))
      (holding-tool ?w ?t)
    )
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 - piece ?p2 - piece)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (piece ?p1)
      (piece ?p2)
      (holding-tool ?w ?t)
      (welder ?t)
    )
    :effect (and
      (welded ?p1 ?p2)
    )
  )

  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (surface ?s)
      (holding-tool ?w ?t)
      (drill ?t)
    )
    :effect (and
      (drilled ?s)
    )
  )

  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (surface ?s)
      (holding-tool ?w ?t)
      (hammer ?t)
      (drilled ?s)
    )
    :effect (and
      (nailed ?s)
    )
  )

  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and
      (worker ?w)
      (piece ?p1)
      (piece ?p2)
      (surface ?s)
      (welded ?p1 ?p2)
      (drilled ?s)
      (nailed ?s)
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
    )
  )
)