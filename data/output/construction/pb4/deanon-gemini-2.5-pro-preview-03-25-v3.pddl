```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    agent
    item7
    item7_type10 - item7
    item7_type8 - item7
    item7_type9 - item7
    part11
    base12
  )

  (:predicates
    ;; Agent properties
    (is_agent ?a - agent)
    (handempty ?a - agent)
    (holding ?a - agent ?i - item7)

    ;; Item properties
    (is_item ?i - item7)
    (is_item_type10 ?i - item7_type10)
    (is_item_type8 ?i - item7_type8)
    (is_item_type9 ?i - item7_type9)
    (item_free ?i - item7)

    ;; Part properties
    (is_part ?p - part11)
    (parts_welded ?p1 - part11 ?p2 - part11)

    ;; Base properties
    (is_base ?b - base12)
    (base_prepared ?b - base12)
    (base_nailed ?b - base12)
    (assembly_on_base ?p1 - part11 ?p2 - part11 ?b - base12) ;; Goal predicate

    ;; Location predicates
    (agent_at_item ?a - agent ?i - item7)
    (agent_at_base ?a - agent ?b - base12)
  )

  ;; Action to pick up an item (tool)
  (:action pick-up-item
    :parameters (?a - agent ?i - item7)
    :precondition (and
      (is_agent ?a)
      (is_item ?i)
      (handempty ?a)
      (agent_at_item ?a ?i) ;; Agent must be at the item's location
      (item_free ?i)        ;; Item must not be held by another agent
    )
    :effect (and
      (holding ?a ?i)
      (not (handempty ?a))
      (not (item_free ?i))
      ;; Agent location predicate (agent_at_item) remains true while holding
    )
  )

  ;; Action to prepare a base using item type 10
  (:action prepare-base
    :parameters (?a - agent ?i - item7_type10 ?b - base12)
    :precondition (and
      (is_agent ?a)
      (is_item_type10 ?i)
      (is_base ?b)
      (holding ?a ?i)        ;; Agent must be holding the correct item
      (agent_at_base ?a ?b) ;; Agent must be at the base
    )
    :effect (and
      (base_prepared ?b)     ;; Base becomes prepared
      (handempty ?a)         ;; Agent's hand becomes free
      (not (holding ?a ?i))  ;; Agent is no longer holding the item
      (item_free ?i)         ;; Item becomes free again
    )
  )

  ;; Action to nail a base using item type 9
  (:action nail-base
    :parameters (?a - agent ?i - item7_type9 ?b - base12)
    :precondition (and
      (is_agent ?a)
      (is_item_type9 ?i)
      (is_base ?b)
      (holding ?a ?i)        ;; Agent must be holding the correct item
      (agent_at_base ?a ?b) ;; Agent must be at the base
      (base_prepared ?b)     ;; Base must be prepared first
    )
    :effect (and
      (base_nailed ?b)       ;; Base becomes nailed
      (handempty ?a)         ;; Agent's hand becomes free
      (not (holding ?a ?i))  ;; Agent is no longer holding the item
      (item_free ?i)         ;; Item becomes free again
    )
  )

  ;; Action to weld two parts using item type 8
  (:action weld-parts
    :parameters (?a - agent ?i - item7_type8 ?p1 - part11 ?p2 - part11)
    :precondition (and
      (is_agent ?a)
      (is_item_type8 ?i)
      (is_part ?p1)          ;; Part 1 must be available
      (is_part ?p2)          ;; Part 2 must be available
      (holding ?a ?i)        ;; Agent must be holding the welding item
      ;; Note: Assumes welding doesn't require a specific agent location
      ;; Note: Assumes planner handles ?p1 != ?p2 implicitly
    )
    :effect (and
      (parts_welded ?p1 ?p2) ;; The two parts become a welded assembly
      (handempty ?a)         ;; Agent's hand becomes free
      (not (holding ?a ?i))  ;; Agent is no longer holding the item
      (item_free ?i)         ;; Item becomes free again
      (not (is_part ?p1))    ;; Part 1 is consumed
      (not (is_part ?p2))    ;; Part 2 is consumed
    )
  )

  ;; Action to place a welded assembly onto a base
  (:action place-assembly
    :parameters (?a - agent ?p1 - part11 ?p2 - part11 ?b - base12)
    :precondition (and
      (is_agent ?a)
      (is_base ?b)
      (parts_welded ?p1 ?p2) ;; The parts must be welded together
      (base_nailed ?b)       ;; The base must be nailed
      (handempty ?a)         ;; Agent must be free to perform placement
      (agent_at_base ?a ?b) ;; Agent must be at the base
    )
    :effect (and
      (assembly_on_base ?p1 ?p2 ?b) ;; Assembly is now on the base (goal state component)
      (not (parts_welded ?p1 ?p2))  ;; The welded state is consumed
    )
  )

  ;; Action for an agent to move from an item location to a base location
  (:action move-agent-item-to-base
    :parameters (?a - agent ?from - item7 ?to - base12)
    :precondition (and
      (is_agent ?a)
      (is_item ?from)
      (is_base ?to)
      (handempty ?a)           ;; Agent must have free hands to move
      (agent_at_item ?a ?from) ;; Agent starts at the item location
    )
    :effect (and
      (agent_at_base ?a ?to)   ;; Agent arrives at the base location
      (not (agent_at_item ?a ?from)) ;; Agent is no longer at the item location
    )
  )

  ;; Action for an agent to move from a base location to an item location
  (:action move-agent-base-to-item
    :parameters (?a - agent ?from - base12 ?to - item7)
    :precondition (and
      (is_agent ?a)
      (is_base ?from)
      (is_item ?to)
      (handempty ?a)            ;; Agent must have free hands to move
      (agent_at_base ?a ?from) ;; Agent starts at the base location
    )
    :effect (and
      (agent_at_item ?a ?to)    ;; Agent arrives at the item location
      (not (agent_at_base ?a ?from)) ;; Agent is no longer at the base location
    )
  )

  ;; Action for an agent to move between base locations
  (:action move-agent-base-to-base
      :parameters (?a - agent ?from - base12 ?to - base12)
      :precondition (and
          (is_agent ?a)
          (is_base ?from)
          (is_base ?to)
          (handempty ?a)            ;; Agent must have free hands to move
          (agent_at_base ?a ?from) ;; Agent starts at the 'from' base
          ;; Note: Assumes planner handles ?from != ?to implicitly via effects
      )
      :effect (and
          (agent_at_base ?a ?to)    ;; Agent arrives at the 'to' base
          (not (agent_at_base ?a ?from)) ;; Agent is no longer at the 'from' base
      )
  )

  ;; Action for an agent to move between item locations
  (:action move-agent-item-to-item
      :parameters (?a - agent ?from - item7 ?to - item7)
      :precondition (and
          (is_agent ?a)
          (is_item ?from)
          (is_item ?to)
          (handempty ?a)            ;; Agent must have free hands to move
          (agent_at_item ?a ?from) ;; Agent starts at the 'from' item
          ;; Note: Assumes planner handles ?from != ?to implicitly via effects
      )
      :effect (and
          (agent_at_item ?a ?to)    ;; Agent arrives at the 'to' item
          (not (agent_at_item ?a ?from)) ;; Agent is no longer at the 'from' item
      )
  )
)
```