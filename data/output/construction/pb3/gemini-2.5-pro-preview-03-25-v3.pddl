```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    worker tool surface piece - object
    drill welder hammer - tool ;; Subtypes of tool
  )

  (:predicates
    ;; Worker state
    (hands-free ?w - worker)
    (holding ?w - worker ?t - tool)
    (can-use-tool ?w - worker ?t - tool)

    ;; Tool state
    (available ?t - tool)

    ;; Piece state
    (piece-free ?p - piece)
    (welded ?p1 - piece ?p2 - piece)

    ;; Surface state
    (hole-drilled ?s - surface)
    (nail-hammered ?s - surface)
    (surface-free ?s - surface)

    ;; Final assembly state (Goal)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
  )

  ;; Actions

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
      (holding ?w ?t)
    )
  )

  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and
      (holding ?w ?t)
    )
    :effect (and
      (hands-free ?w)
      (available ?t)
      (not (holding ?w ?t))
    )
  )

  (:action drill-hole
    :parameters (?w - worker ?t - drill ?s - surface)
    :precondition (and
      (holding ?w ?t)
      (not (hole-drilled ?s))
    )
    :effect (and
      (hole-drilled ?s)
    )
  )

  (:action hammer-nail
    :parameters (?w - worker ?t - hammer ?s - surface)
    :precondition (and
      (holding ?w ?t)
      (hole-drilled ?s)
      (not (nail-hammered ?s))
    )
    :effect (and
      (nail-hammered ?s)
    )
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - welder ?p1 - piece ?p2 - piece)
    :precondition (and
      (holding ?w ?t)
      (piece-free ?p1)
      (piece-free ?p2)
      ;; Implicit assumption: ?p1 and ?p2 are different pieces.
    )
    :effect (and
      (welded ?p1 ?p2)
      (not (piece-free ?p1))
      (not (piece-free ?p2))
    )
  )

  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and
      (hands-free ?w) ;; Worker needs hands free to place the assembly
      (welded ?p1 ?p2)
      (hole-drilled ?s)
      (nail-hammered ?s)
      (surface-free ?s)
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
      (not (surface-free ?s))
      (not (welded ?p1 ?p2)) ;; The welded assembly is now mounted, no longer just 'welded'
    )
  )
)
```