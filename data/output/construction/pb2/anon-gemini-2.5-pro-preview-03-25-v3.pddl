```pddl
(define (domain construction-site)
  (:requirements :strips :typing)

  (:types
    agent item7 item11 item12 - object
  )

  (:predicates
    (free ?a - agent)                ; Agent is not holding anything
    (item7 ?i - item7)               ; Item is available on the ground/site (type 7)
    (item11 ?i - item11)             ; Item is available (type 11)
    (item12 ?i - item12)             ; Item is available (type 12)
    (has-prop8 ?i - item7)           ; Item has property 8
    (has-prop9 ?i - item7)           ; Item has property 9
    (has-prop10 ?i - item7)          ; Item has property 10
    (has-prop13 ?a - agent)          ; Agent has property 13 (capability?)
    (has-prop14 ?i - item7)          ; Item has property 14
    (can-reach ?a - agent ?i - item7); Agent can reach the item
    (holds ?a - agent ?i - item7)    ; Agent is holding the item
    (welded ?i - item7 ?p1 - item11 ?p2 - item11) ; Item i has p1 and p2 welded to it
    (prop1-added ?i - item7 ?p - item12)         ; Property 1 added to item i related to item p
    (nailed ?i - item7 ?p - item12)              ; Item i has been nailed related to item p
    (goal-achieved ?p1 - item11 ?p2 - item11 ?p3 - item12) ; Sub-goal achieved
  )

  (:action pick-up-item7
    :parameters (?a - agent ?i - item7)
    :precondition (and
      (free ?a)
      (item7 ?i)
      (can-reach ?a ?i)
    )
    :effect (and
      (holds ?a ?i)
      (not (free ?a))
      (not (item7 ?i))
    )
  )

  (:action drop-item7
    :parameters (?a - agent ?i - item7)
    :precondition (and
      (holds ?a ?i)
      ; (can-reach ?a ?i) ; Optional: Assumes agent needs to be able to reach the drop location
    )
    :effect (and
      (free ?a)
      (item7 ?i)
      (not (holds ?a ?i))
    )
  )

  (:action weld-item11s
    :parameters (?a - agent ?i - item7 ?p1 - item11 ?p2 - item11)
    :precondition (and
      (holds ?a ?i)
      (has-prop8 ?i)
      (item11 ?p1)
      (item11 ?p2)
      (not (= ?p1 ?p2)) ; Ensure two different items are used
    )
    :effect (and
      (welded ?i ?p1 ?p2)
      (not (item11 ?p1)) ; Consume the items
      (not (item11 ?p2))
    )
  )

  (:action add-prop1
    :parameters (?a - agent ?i - item7 ?p - item12)
    :precondition (and
      (holds ?a ?i)
      (has-prop10 ?i)
      (item12 ?p)
    )
    :effect (and
      (prop1-added ?i ?p)
    )
  )

  (:action nail-item
    :parameters (?a - agent ?i - item7 ?p - item12)
    :precondition (and
      (holds ?a ?i)
      (has-prop9 ?i)
      (item12 ?p)
      ; (can-reach ?a ?i) ; Maybe redundant if holding, but could mean reachability to nail area
    )
    :effect (and
      (nailed ?i ?p)
    )
  )

  (:action place-assembly
    :parameters (?a - agent ?i1 - item7 ?i2 - item7 ?p1 - item11 ?p2 - item11 ?p - item12)
    :precondition (and
      (free ?a)
      (has-prop13 ?a)
      (welded ?i1 ?p1 ?p2)
      (prop1-added ?i1 ?p)
      (nailed ?i2 ?p)
      (item12 ?p)
      (has-prop14 ?i1)
    )
    :effect (and
      (goal-achieved ?p1 ?p2 ?p)
      (not (welded ?i1 ?p1 ?p2)) ; Consume intermediate states
      (not (prop1-added ?i1 ?p))
      (not (nailed ?i2 ?p))
      ; (item7 ?i1) ; Does the item become available again? Trace doesn't specify. Assume not.
      ; (item11 ?p1) ; Do the welded items reappear? Assume not.
      ; (item11 ?p2)
    )
  )

)
```