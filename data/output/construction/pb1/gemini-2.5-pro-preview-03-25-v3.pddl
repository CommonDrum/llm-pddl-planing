```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    agent item - object
  )

  (:predicates
    ; Agent state
    (agent-free ?a - agent)
    (holding ?a - agent ?i - item)
    (has-prop6 ?a - agent)    ; Corresponds to worker
    (has-prop13 ?a - agent)   ; Corresponds to hands-free

    ; Item properties and states
    (is-weldable ?i - item)   ; Corresponds to piece
    (is-base ?i - item)       ; Corresponds to surface
    (is-pickupable ?i - item) ; Corresponds to tool
    (is-nailer ?i - item)     ; Corresponds to hammer (tool property)
    (is-processor10 ?i - item); Corresponds to drill (tool property)
    (is-welder ?i - item)     ; Corresponds to welder (tool property)
    (has-prop14 ?i - item)    ; Corresponds to available

    ; Relationships and intermediate states
    (can-reach ?a - agent ?i - item) ; Corresponds to can-use-tool
    (welded ?i1 - item ?i2 - item)
    (nailed ?i - item)
    (processed-by-10 ?i - item)
    (assembled ?i1 - item ?i2 - item ?b - item) ; Corresponds to mounted (goal)
  )

  (:action pick-up
    :parameters (?a - agent ?i - item)
    :precondition (and
      (agent-free ?a)
      (is-pickupable ?i)
      (can-reach ?a ?i)
    )
    :effect (and
      (holding ?a ?i)
      (not (agent-free ?a))
      (not (is-pickupable ?i))
      (not (can-reach ?a ?i))
    )
  )

  (:action drop
    :parameters (?a - agent ?i - item)
    :precondition (and
      (holding ?a ?i)
    )
    :effect (and
      (agent-free ?a)
      (not (holding ?a ?i))
      (is-pickupable ?i)
      (can-reach ?a ?i) ; Assume item is dropped where agent can reach it
    )
  )

  (:action weld
    :parameters (?a - agent ?tool - item ?i1 - item ?i2 - item)
    :precondition (and
      (holding ?a ?tool)
      (is-welder ?tool)
      (is-weldable ?i1)
      (is-weldable ?i2)
      ; Assuming i1 and i2 must be different, though not explicitly required by standard PDDL
      ; (different ?i1 ?i2) ; Use if planner supports inequality preconditions
    )
    :effect (and
      (welded ?i1 ?i2)
      (not (is-weldable ?i1))
      (not (is-weldable ?i2))
    )
  )

  (:action nail
    :parameters (?a - agent ?tool - item ?target - item)
    :precondition (and
      (holding ?a ?tool)
      (is-nailer ?tool)
    )
    :effect (and
      (nailed ?target)
    )
  )

  (:action process-10 ; Renamed from drill-hole for clarity
    :parameters (?a - agent ?tool - item ?target - item)
    :precondition (and
      (holding ?a ?tool)
      (is-processor10 ?tool)
    )
    :effect (and
      (processed-by-10 ?target)
    )
  )

  (:action place-assembly ; Renamed from place-welded-predicate11s-surface
    :parameters (?a - agent ?i1 - item ?i2 - item ?b - item)
    :precondition (and
      (agent-free ?a)
      (welded ?i1 ?i2)
      (is-base ?b)
    )
    :effect (and
      (assembled ?i1 ?i2 ?b)
      (not (welded ?i1 ?i2))
      ; Base might or might not be consumed, assuming it's not based on goal structure
      ; (not (is-base ?b))
    )
  )
)
```