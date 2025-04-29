```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    worker tool piece surface - object
    hammer drill welder - tool ; Subtypes for tools
  )

  (:predicates
    (hands-free ?w - worker)
    (holding ?w - worker ?t - tool)
    (available ?t - tool)
    (can-use-tool ?w - worker ?t - tool)
    (has-hole ?s - surface)
    (has-nail ?s - surface)
    (piece-available ?p - piece)
    (welded ?p1 - piece ?p2 - piece)
    (mounted ?p1 - piece ?p2 - piece ?s - surface)

    ; Predicates to represent tool types if not using subtypes in :types
    ; (hammer ?t - tool)
    ; (drill ?t - tool)
    ; (welder ?t - tool)
    ; Note: Using subtypes in :types is generally preferred, but the example init used predicates.
    ; We will use subtypes here for better structure. The problem file would need adjustment
    ; e.g., hammer1 - hammer, drill1 - drill, welder1 - welder in :objects
    ; and remove (hammer hammer1), (drill drill1), (welder welder1) from :init
    ; However, to strictly match the provided init's style, we could use predicates instead of subtypes.
    ; Let's stick to subtypes as it's better PDDL practice. The user can adjust the problem file.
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
      (holding ?w ?t)
    )
  )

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

  (:action drill-hole
    :parameters (?w - worker ?t - drill ?s - surface)
    :precondition (and
      (holding ?w ?t)
    )
    :effect (and
      (has-hole ?s)
    )
  )

  (:action hammer-nail
    :parameters (?w - worker ?t - hammer ?s - surface)
    :precondition (and
      (holding ?w ?t)
    )
    :effect (and
      (has-nail ?s)
    )
  )

  (:action weld-pieces
    :parameters (?w - worker ?t - welder ?p1 - piece ?p2 - piece)
    :precondition (and
      (holding ?w ?t)
      (piece-available ?p1)
      (piece-available ?p2)
      (not (= ?p1 ?p2))
    )
    :effect (and
      (welded ?p1 ?p2)
      (not (piece-available ?p1))
      (not (piece-available ?p2))
    )
  )

  (:action place-welded-pieces-surface
    :parameters (?w - worker ?p1 - piece ?p2 - piece ?s - surface)
    :precondition (and
      (hands-free ?w) ; Worker needs free hands to carry the assembly
      (welded ?p1 ?p2)
      (has-hole ?s)
      (has-nail ?s)
    )
    :effect (and
      (mounted ?p1 ?p2 ?s)
      (not (welded ?p1 ?p2)) ; The welded assembly is now mounted
    )
  )
)
```