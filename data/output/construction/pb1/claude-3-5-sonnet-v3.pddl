(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    worker
    tool
    piece
    surface
  )

  (:predicates
    (worker ?w - worker)
    (tool ?t - tool)
    (piece ?p - piece)
    (surface ?s - surface)
    (hammer ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (hands-free ?w - worker)
    (holding-tool ?w - worker ?t - tool)
    (available ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (welded ?p1 ?p2 - piece)
    (drilled ?s - surface)
    (hammered ?s - surface)
    (mounted ?p1 ?p2 - piece ?s - surface)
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

  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (holding-tool ?w ?t)
    )
    :effect (and
      (hands-free ?w)
      (available ?t)
      (not (holding-tool ?w ?t))
    )
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 ?p2 - piece)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (piece ?p1)
      (piece ?p2)
      (welder ?t)
      (holding-tool ?w ?t)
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
      (drill ?t)
      (holding-tool ?w ?t)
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
      (hammer ?t)
      (holding-tool ?w ?t)
    )
    :effect (and
      (hammered ?s)
    )
  )

  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 ?p2 - piece ?s - surface)
    :precondition (and
      (worker ?w)
      (piece ?p1)
      (piece ?p2)
      (surface ?s)
      (welded ?p1 ?p2)
      (drilled ?s)
      (hammered ?s)
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
    )
  )
)