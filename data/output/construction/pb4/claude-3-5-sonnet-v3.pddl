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
    (hole-drilled ?s - surface)
    (nail-hammered ?s - surface)
    (welded ?p1 ?p2 - piece)
    (mounted ?p1 ?p2 - piece ?s - surface)
  )

  (:action pick-up-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and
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

  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holding-tool ?w ?t)
      (drill ?t)
    )
    :effect (and
      (hole-drilled ?s)
    )
  )

  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holding-tool ?w ?t)
      (hammer ?t)
      (hole-drilled ?s)
    )
    :effect (and
      (nail-hammered ?s)
    )
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 ?p2 - piece)
    :precondition (and
      (holding-tool ?w ?t)
      (welder ?t)
    )
    :effect (and
      (welded ?p1 ?p2)
    )
  )

  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 ?p2 - piece ?s - surface)
    :precondition (and
      (hands-free ?w)
      (welded ?p1 ?p2)
      (nail-hammered ?s)
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
    )
  )
)