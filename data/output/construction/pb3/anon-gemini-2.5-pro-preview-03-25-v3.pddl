```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    agent tool part base - object
  )

  (:predicates
    (agent_free ?a - agent)
    (holding ?a - agent ?t - tool)
    (agent_at ?a - agent ?t - tool) ; Assuming agent needs to be at tool's location to pick/drop
    (tool_available ?t - tool)
    (part_available ?p - part)
    (tool_has_type10_prop ?t - tool)
    (tool_has_type8_prop ?t - tool)
    (tool_has_type9_prop ?t - tool)
    (base_prepared1 ?b - base)
    (base_prepared2 ?b - base)
    (parts_welded ?p1 - part ?p2 - part)
    (assembled ?p1 - part ?p2 - part ?b - base)
  )

  (:action pick-up-tool
    :parameters (?a - agent ?t - tool)
    :precondition (and
      (agent_at ?a ?t)
      (agent_free ?a)
      (tool_available ?t)
    )
    :effect (and
      (holding ?a ?t)
      (not (agent_free ?a))
      (not (tool_available ?t))
    )
  )

  (:action drop-tool
    :parameters (?a - agent ?t - tool)
    :precondition (and
      (agent_at ?a ?t)
      (holding ?a ?t)
    )
    :effect (and
      (agent_free ?a)
      (tool_available ?t)
      (not (holding ?a ?t))
    )
  )

  (:action apply-type10
    :parameters (?a - agent ?t - tool ?b - base)
    :precondition (and
      (holding ?a ?t)
      (tool_has_type10_prop ?t)
    )
    :effect (and
      (base_prepared1 ?b)
    )
  )

  (:action apply-type9
    :parameters (?a - agent ?t - tool ?b - base)
    :precondition (and
      (holding ?a ?t)
      (tool_has_type9_prop ?t)
    )
    :effect (and
      (base_prepared2 ?b)
    )
  )

  (:action weld-parts
    :parameters (?a - agent ?t - tool ?p1 - part ?p2 - part)
    :precondition (and
      (holding ?a ?t)
      (tool_has_type8_prop ?t)
      (part_available ?p1)
      (part_available ?p2)
      (not (= ?p1 ?p2)) ; Ensure parts are different
    )
    :effect (and
      (parts_welded ?p1 ?p2)
      (not (part_available ?p1))
      (not (part_available ?p2))
    )
  )

  (:action place-welded-assembly
    :parameters (?a - agent ?p1 - part ?p2 - part ?b - base)
    :precondition (and
      (agent_free ?a)
      (parts_welded ?p1 ?p2)
      (base_prepared1 ?b)
      (base_prepared2 ?b)
    )
    :effect (and
      (assembled ?p1 ?p2 ?b)
      (not (parts_welded ?p1 ?p2))
      ; Optionally consume preparations, assuming they are single-use per base
      (not (base_prepared1 ?b))
      (not (base_prepared2 ?b))
    )
  )
)
```