(define (domain construction-site)
  (:requirements :strips :negative-preconditions)

  (:predicates
    (holds ?worker ?tool)
    (hole ?surface)
    (nail-in ?surface)
    (welded ?piece1 ?piece2)
    (can-use-tool ?worker ?tool)
    (mounted ?piece1 ?piece2 ?surface)
    (worker ?worker)
    (tool ?tool)
    (welder ?tool)
    (hammer ?tool)
    (drill ?tool)
    (piece ?piece)
    (surface ?surface)
    (hands-free ?worker)
    (available ?tool)
  )


  (:action pick-up-tool
    :parameters (?worker ?tool)
    :precondition (and
      (worker ?worker)
      (tool ?tool)
      (not (holds ?worker ?tool))
      (hands-free ?worker)
      (available ?tool)
    )
    :effect (and
      (holds ?worker ?tool)
      (not (hands-free ?worker))
      (not (available ?tool))
    )
  )


  (:action drop-tool
    :parameters (?worker ?tool)
    :precondition (and
      (worker ?worker)
      (tool ?tool)
      (holds ?worker ?tool)
    )
    :effect (and
      (not (holds ?worker ?tool))
      (hands-free ?worker)
      (available ?tool)
    )
  )


  (:action drill-hole
    :parameters (?worker ?tool ?surface)
    :precondition (and
      (worker ?worker)
      (tool ?tool)
      (drill ?tool)
      (holds ?worker ?tool)
      (can-use-tool ?worker ?tool)
      (not (hole ?surface))
    )
    :effect (and
      (hole ?surface)
    )
  )


  (:action hammer-nail
    :parameters (?worker ?tool ?surface)
    :precondition (and
      (worker ?worker)
      (tool ?tool)
      (hammer ?tool)
      (holds ?worker ?tool)
      (can-use-tool ?worker ?tool)
      (hammer ?tool)
      (not (nail-in ?surface))
    )
    :effect (and
      (nail-in ?surface)
    )
  )

  (:action weld-pieces
    :parameters (?worker ?tool ?piece1 ?piece2)
    :precondition (and
      (worker ?worker)
      (tool ?tool)
      (welder ?tool)
      (holds ?worker ?tool)
      (can-use-tool ?worker ?tool)
      (not (welded ?piece1 ?piece2))
      (not (welded ?piece2 ?piece1))
    )
    :effect (and
      (welded ?piece1 ?piece2)
    )
  )

 
  (:action place-welded-pieces-surface
    :parameters (?worker ?piece1 ?piece2 ?surface)
    :precondition (and
      (worker ?worker)
      (surface ?surface)
      (piece ?piece1)
      (piece ?piece2)
      (hands-free ?worker)
      (welded ?piece1 ?piece2)
      (hole ?surface)
      (nail-in ?surface)
      (not (mounted ?piece1 ?piece2 ?surface))
    )
    :effect (and
      (mounted ?piece1 ?piece2 ?surface)
    )
  )
)