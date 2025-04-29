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
    (holds ?w - worker ?t - tool)
    (available ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (hammer ?t - tool)
    (welded ?p1 - piece ?p2 - piece)
    (drilled ?s - surface)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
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
      (holds ?w ?t)
    )
  )

  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (holds ?w ?t)
    :effect (and
      (hands-free ?w)
      (available ?t)
      (not (holds ?w ?t))
    )
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 - piece ?p2 - piece)
    :precondition (and
      (holds ?w ?t)
      (welder ?t)
    )
    :effect (welded ?p1 ?p2)
  )

  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holds ?w ?t)
      (drill ?t)
    )
    :effect (drilled ?s)
  )

  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holds ?w ?t)
      (hammer ?t)
      (drilled ?s)
    )
    :effect (and (drilled ?s))
  )

  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and
      (welded ?p1 ?p2)
      (drilled ?s)
    )
    :effect (mounted ?p1 ?p2 ?s)
  )
)