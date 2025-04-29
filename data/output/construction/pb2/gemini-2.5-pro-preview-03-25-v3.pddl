```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    worker tool surface piece
  )

  (:predicates
    ; Worker states
    (hands-free ?w - worker)
    (holds ?w - worker ?t - tool)
    (can-use-tool ?w - worker ?t - tool)

    ; Tool states & capabilities
    (available ?t - tool)
    (drill ?t - tool)
    (welder ?t - tool)
    (hammer ?t - tool)

    ; Piece states
    (available-piece ?p - piece) ; Indicates a piece is not yet part of a welded structure
    (welded ?p1 - piece ?p2 - piece) ; Indicates two pieces are welded together

    ; Surface states
    (has-hole ?s - surface) ; Indicates a surface has been drilled
    (has-nail ?s - surface) ; Indicates a surface has had a nail hammered in

    ; Final assembly state
    (mounted ?p1 - piece ?p2 - piece ?s - surface) ; Indicates welded pieces are mounted on a surface
  )

  ; Action for a worker to pick up an available tool they can use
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

  ; Action for a worker to drop a tool they are holding
  (:action drop-tool
    :parameters (?w - worker ?t - tool)
    :precondition (and
      (holds ?w ?t)
    )
    :effect (and
      (not (holds ?w ?t))
      (hands-free ?w)
      (available ?t)
    )
  )

  ; Action for a worker to weld two available pieces together using a welder tool
  (:action weld-pieces
    :parameters (?w - worker ?t - tool ?p1 - piece ?p2 - piece)
    :precondition (and
      (holds ?w ?t)
      (welder ?t)
      (available-piece ?p1)
      (available-piece ?p2)
      ; Implicitly assumes p1 and p2 are different objects
    )
    :effect (and
      (not (available-piece ?p1))
      (not (available-piece ?p2))
      (welded ?p1 ?p2)
    )
  )

  ; Action for a worker to drill a hole in a surface using a drill tool
  (:action drill-hole
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holds ?w ?t)
      (drill ?t)
      (not (has-hole ?s)) ; Can only drill if no hole exists yet
    )
    :effect (and
      (has-hole ?s)
    )
  )

  ; Action for a worker to hammer a nail into a surface using a hammer tool
  (:action hammer-nail
    :parameters (?w - worker ?t - tool ?s - surface)
    :precondition (and
      (holds ?w ?t)
      (hammer ?t)
      (not (has-nail ?s)) ; Can only hammer if no nail exists yet
    )
    :effect (and
      (has-nail ?s)
    )
  )

  ; Action for a worker (with free hands) to place welded pieces onto a prepared surface
  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and
      (hands-free ?w) ; Worker needs free hands to manipulate the structure
      (welded ?p1 ?p2) ; Pieces must be welded
      (has-hole ?s)    ; Surface must have a hole
      (has-nail ?s)    ; Surface must have a nail
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
      (not (welded ?p1 ?p2)) ; Welded state is consumed by mounting
      (not (has-hole ?s))    ; Hole preparation is consumed
      (not (has-nail ?s))    ; Nail preparation is consumed
    )
  )
)
```