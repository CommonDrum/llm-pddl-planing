```pddl
(define (domain construction-site)
  (:requirements :strips :typing :equality)

  (:types
    worker tool surface piece
  )

  (:predicates
    ; Static predicates (usually defined in init, not changed by actions)
    (worker ?w - worker)
    (tool ?t - tool)
    (surface ?s - surface)
    (piece ?p - piece)
    (can-use-tool ?w - worker ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (hammer ?t - tool)

    ; Dynamic predicates (changed by actions)
    (hands-free ?w - worker)
    (available ?t - tool)
    (holding ?w - worker ?t - tool)
    (welded ?p1 - piece ?p2 - piece)
    (drilled ?s - surface)
    (nailed ?s - surface)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)
  )

  ; Action to pick up a tool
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

  ; Action to put down a tool
  (:action put-down-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and
      (holding ?w ?t)
    )
    :effect (and
      (not (holding ?w ?t))
      (hands-free ?w)
      (available ?t)
    )
  )

  ; Action to weld two pieces together
  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 - piece ?p2 - piece)
    :precondition (and
      (holding ?w ?t)
      (welder ?t)
      (not (= ?p1 ?p2)) ; Ensure pieces are different
      ; Assuming pieces are available if not already welded in this specific way
      ; Could add (not (welded ?p1 ?p2)) if welding is idempotent or consumes availability
    )
    :effect (and
      (welded ?p1 ?p2)
    )
  )

  ; Action to hammer a nail into a surface
  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holding ?w ?t)
      (hammer ?t)
      ; Assuming hammering can be done anytime, even if already nailed
    )
    :effect (and
      (nailed ?s)
    )
  )

  ; Action to drill a hole into a surface
  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holding ?w ?t)
      (drill ?t)
      ; Assuming drilling can be done anytime, even if already drilled
    )
    :effect (and
      (drilled ?s)
    )
  )

  ; Action to place welded pieces onto a prepared surface
  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and
      (hands-free ?w)
      (welded ?p1 ?p2)
      (drilled ?s)
      (nailed ?s)
      ; Assuming mounting doesn't consume the welded state, based on goal
      ; Could add (not (mounted ?p1 ?p2 ?s)) if mounting is idempotent
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
    )
  )
)
```