(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    worker
    tool
    surface
    piece
  )

  (:predicates
    (worker ?w - worker)
    (hands-free ?w - worker)
    (piece ?p - piece)
    (surface ?s - surface)
    (tool ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (hammer ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (available ?t - tool)
    (holding ?w - worker ?t - tool)
    (drilled ?s - surface)
    (nailed ?s - surface)
    (welded ?p1 ?p2 - piece)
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
      (holding ?w ?t)
    )
  )

  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (holding ?w ?t)
    )
    :effect (and
      (hands-free ?w)
      (available ?t)
      (not (holding ?w ?t))
    )
  )

  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (worker ?w)
      (drill ?t)
      (surface ?s)
      (holding ?w ?t)
    )
    :effect (drilled ?s)
  )

  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (worker ?w)
      (hammer ?t)
      (surface ?s)
      (holding ?w ?t)
      (drilled ?s)
    )
    :effect (nailed ?s)
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 ?p2 - piece)
    :precondition (and
      (worker ?w)
      (welder ?t)
      (piece ?p1)
      (piece ?p2)
      (holding ?w ?t)
    )
    :effect (welded ?p1 ?p2)
  )

  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 ?p2 - piece ?s - surface)
    :precondition (and
      (worker ?w)
      (piece ?p1)
      (piece ?p2)
      (surface ?s)
      (hands-free ?w)
      (welded ?p1 ?p2)
      (drilled ?s)
      (nailed ?s)
    )
    :effect (mounted ?p1 ?p2 ?s)
  )
)