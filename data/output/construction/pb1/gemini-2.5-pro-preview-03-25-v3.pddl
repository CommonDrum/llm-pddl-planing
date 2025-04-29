```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    worker tool surface piece - object
  )

  (:predicates
    (worker ?w - worker)
    (tool ?t - tool)
    (surface ?s - surface)
    (piece ?p - piece)
    (hands-free ?w - worker)
    (holding ?w - worker ?t - tool)
    (available ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (hammer ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (welded ?p1 - piece ?p2 - piece)
    (has-hole ?s - surface)
    (has-nail ?s - surface)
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
      (holding ?w ?t)
      (not (hands-free ?w))
      (not (available ?t))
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
      (not (holding ?w ?t))
      (hands-free ?w)
      (available ?t)
    )
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 - piece ?p2 - piece)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (piece ?p1)
      (piece ?p2)
      (holding ?w ?t)
      (welder ?t)
    )
    :effect (and
      (welded ?p1 ?p2)
    )
  )

  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (surface ?s)
      (holding ?w ?t)
      (hammer ?t)
    )
    :effect (and
      (has-nail ?s)
    )
  )

  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (worker ?w)
      (tool ?t)
      (surface ?s)
      (holding ?w ?t)
      (drill ?t)
    )
    :effect (and
      (has-hole ?s)
    )
  )

  (:action mount-pieces
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and
      (worker ?w)
      (piece ?p1)
      (piece ?p2)
      (surface ?s)
      (welded ?p1 ?p2)
      (has-hole ?s)
      (has-nail ?s)
      (hands-free ?w)
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
      ; Optional: Consume preconditions if they cannot be reused
      ; (not (welded ?p1 ?p2))
      ; (not (has-hole ?s))
      ; (not (has-nail ?s))
    )
  )
)
```