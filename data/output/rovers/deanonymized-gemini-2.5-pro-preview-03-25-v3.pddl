```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    agent item store location resource_type order goal_state_type - object
  )
  (:predicates
    ; Static predicates from initial state
    (connected ?l1 - location ?l2 - location)            ; visible (Symmetric in init state)
    (location_property_A ?l - location)                 ; at_soil_sample
    (location_property_B ?l - location)                 ; at_rock_sample
    (store_for_item ?s - store ?i - item)               ; store_of
    (item_property_A ?i - item)                         ; equipped_for_soil_analysis
    (item_property_B ?i - item)                         ; equipped_for_imaging
    (item_property_C ?i - item)                         ; equipped_for_rock_analysis
    (item_can_move_between ?i - item ?l1 - location ?l2 - location) ; can_traverse (Symmetric in init state)
    (order_requests_item ?o - order ?i - item)          ; on_board
    (order_goal_state ?o - order ?gst - goal_state_type) ; calibration_target
    (order_needs_resource ?o - order ?rt - resource_type) ; supports
    (goal_state_at_location ?gst - goal_state_type ?l - location) ; visible_from
    ; (agent_available ?a - agent)                      ; channel_free (Seems static/always true for general)

    ; Dynamic predicates
    (agent_at ?a - agent ?l - location)                 ; at_lander
    (item_at ?i - item ?l - location)                   ; at
    (item_available ?i - item)                          ; available
    (store_available ?s - store)                        ; empty
    (order_ready_for_resource ?o - order ?l - location) ; Intermediate state after calibrate
    (order_resource_added ?o - order ?rt - resource_type ?l - location) ; Intermediate state after take_image
  )

  ; Action 1: Autonomous item movement
  (:action move_item_autonomous
    :parameters (?i - item ?l_from - location ?l_to - location)
    :precondition (and
        (item_at ?i ?l_from)
        (item_available ?i)
        (connected ?l_from ?l_to)
        (item_can_move_between ?i ?l_from ?l_to)
    )
    :effect (and
        (not (item_at ?i ?l_from))
        (item_at ?i ?l_to)
    )
  )

  ; Action 2/3: Store item
  (:action store_item
    :parameters (?i - item ?s - store ?l - location)
    :precondition (and
        (item_at ?i ?l)
        (store_for_item ?s ?i)
        (store_available ?s)
        (item_available ?i)
    )
    :effect (and
        (not (item_available ?i))
        (not (store_available ?s))
    )
  )

  ; Action 4: Retrieve item
  (:action retrieve_item
    :parameters (?i - item ?s - store ?l - location)
    :precondition (and
        (item_at ?i ?l) ; Need location to know where the item is, even if stored
        (store_for_item ?s ?i)
        (not (store_available ?s))
        (not (item_available ?i))
    )
    :effect (and
        (item_available ?i)
        (store_available ?s)
    )
  )

  ; Action 5: Initiate order processing
  (:action initiate_order_processing
    :parameters (?i - item ?o - order ?gst - goal_state_type ?l - location)
    :precondition (and
        (item_at ?i ?l)
        (order_requests_item ?o ?i)
        (order_goal_state ?o ?gst)
        (goal_state_at_location ?gst ?l)
        (item_available ?i)
    )
    :effect (and
        (not (item_available ?i))
        (order_ready_for_resource ?o ?l)
    )
  )

  ; Action 6: Add resource to order
  (:action add_resource_to_order
    :parameters (?i - item ?l - location ?gst - goal_state_type ?o - order ?rt - resource_type)
    :precondition (and
        (item_at ?i ?l) ; Item must still be at the location
        (order_requests_item ?o ?i)
        (order_goal_state ?o ?gst)
        (goal_state_at_location ?gst ?l)
        (order_needs_resource ?o ?rt)
        (order_ready_for_resource ?o ?l)
    )
    :effect (and
        (not (order_ready_for_resource ?o ?l))
        (order_resource_added ?o ?rt ?l)
    )
  )

  ; Action 7: Agent moves item (Type A items - equipped_for_soil_analysis)
  (:action agent_move_item_typeA
    :parameters (?i - item ?a - agent ?l_item_from - location ?l_item_to - location ?l_agent_dest - location)
    :precondition (and
        (item_at ?i ?l_item_from)
        (agent_at ?a ?l_item_from)
        (connected ?l_item_from ?l_item_to)
        (item_can_move_between ?i ?l_item_from ?l_item_to)
        (item_available ?i)
        (connected ?l_item_to ?l_agent_dest) ; Agent moves from item's destination
        (item_property_A ?i)
        ; (agent_available ?a) ; Assuming agent is always available
    )
    :effect (and
        (not (item_at ?i ?l_item_from))
        (item_at ?i ?l_item_to)
        (not (agent_at ?a ?l_item_from))
        (agent_at ?a ?l_agent_dest)
    )
  )

  ; Action 8: Agent moves item (Type B items - equipped_for_imaging)
  (:action agent_move_item_typeB
    :parameters (?i - item ?a - agent ?l_item_from - location ?l_item_to - location ?l_agent_dest - location)
    :precondition (and
        (item_at ?i ?l_item_from)
        (agent_at ?a ?l_item_from)
        (connected ?l_item_from ?l_item_to)
        (item_can_move_between ?i ?l_item_from ?l_item_to)
        (item_available ?i)
        (connected ?l_item_to ?l_agent_dest) ; Agent moves from item's destination
        (item_property_B ?i)
        ; (agent_available ?a) ; Assuming agent is always available
    )
    :effect (and
        (not (item_at ?i ?l_item_from))
        (item_at ?i ?l_item_to)
        (not (agent_at ?a ?l_item_from))
        (agent_at ?a ?l_agent_dest)
    )
  )

  ; Action 9: Agent completes order processing
  (:action agent_complete_order
    :parameters (?i - item ?a - agent ?gst - goal_state_type ?rt - resource_type ?l_item - location ?l_agent_dest - location ?o - order)
    :precondition (and
        (item_at ?i ?l_item)
        (agent_at ?a ?l_item)
        (order_resource_added ?o ?rt ?l_item)
        ; Need to ensure this is the correct order/item/goal/resource
        (order_requests_item ?o ?i)
        (order_goal_state ?o ?gst)
        (goal_state_at_location ?gst ?l_item)
        (order_needs_resource ?o ?rt)
        ; Agent needs path to destination
        (connected ?l_item ?l_agent_dest)
        ; (agent_available ?a) ; Assuming agent is always available
    )
    :effect (and
        (not (agent_at ?a ?l_item))
        (agent_at ?a ?l_agent_dest)
        (not (order_resource_added ?o ?rt ?l_item))
        (item_available ?i) ; Item becomes available again after processing
    )
  )
)
```