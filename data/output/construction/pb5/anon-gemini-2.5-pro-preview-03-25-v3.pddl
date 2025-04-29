```pddl
(define (domain construction-site-inferred)
  (:requirements :typing :equality)

  (:types
    agent template partA partB - object
  )

  (:predicates
    ; Object types
    (is_agent ?a - agent)
    (is_template ?t - template)
    (is_partA ?pa - partA)
    (is_partB ?pb - partB)

    ; Agent states
    (agent_available ?a - agent) ; Corresponds to predicate13
    (holding_template ?a - agent ?t - template)
    (agent_at_template ?a - agent ?t - template) ; Corresponds to predicate4

    ; Template states
    (template_available ?t - template) ; Corresponds to predicate14
    (template_weldable ?t - template) ; Corresponds to predicate8
    (template_needs_nailing ?t - template) ; Corresponds to predicate9
    (template_needs_partB_prep ?t - template) ; Corresponds to predicate10

    ; Part states
    (partA_available ?pa - partA) ; Inferred from predicate11 (is_partA)

    ; Intermediate assembly states (linked to template)
    (template_welded_pair ?t - template ?pa1 - partA ?pa2 - partA)
    (template_nailed_for_partB ?t - template ?pb - partB)
    (template_prepped_for_partB ?t - template ?pb - partB) ; Corresponds to predicate10-predicate1 action result

    ; Goal state
    (assembly_complete ?pa1 - partA ?pa2 - partA ?pb - partB) ; Corresponds to predicate5
    
    ; Static types inferred from initial state predicates
    (type_predicate6 ?o - object) ; Corresponds to predicate6 (agent type marker)
    (type_predicate7 ?o - object) ; Corresponds to predicate7 (template type marker)
    (type_predicate11 ?o - object) ; Corresponds to predicate11 (partA type marker)
    (type_predicate12 ?o - object) ; Corresponds to predicate12 (partB type marker)

  )

  (:action pick-up-template
    :parameters (?a - agent ?t - template)
    :precondition (and
      (is_agent ?a)
      (is_template ?t)
      (agent_available ?a)
      (template_available ?t)
      (agent_at_template ?a ?t)
    )
    :effect (and
      (holding_template ?a ?t)
      (not (agent_available ?a))
      (not (template_available ?t))
      (not (agent_at_template ?a ?t))
    )
  )

  (:action put-down-template
      :parameters (?a - agent ?t - template)
      :precondition (and
          (is_agent ?a)
          (is_template ?t)
          (holding_template ?a ?t)
      )
      :effect (and
          (agent_available ?a)
          (template_available ?t)
          (agent_at_template ?a ?t) 
          (not (holding_template ?a ?t))
      )
  )

  (:action weld-partA-pair
    :parameters (?a - agent ?t - template ?pa1 - partA ?pa2 - partA)
    :precondition (and
      (is_agent ?a)
      (is_template ?t)
      (is_partA ?pa1)
      (is_partA ?pa2)
      (holding_template ?a ?t)
      (template_weldable ?t)
      (partA_available ?pa1)
      (partA_available ?pa2)
      (not (= ?pa1 ?pa2)) ; Ensure parts are different
    )
    :effect (and
      (template_welded_pair ?t ?pa1 ?pa2)
      (not (partA_available ?pa1))
      (not (partA_available ?pa2))
    )
  )

  (:action nail-template-for-partB
    :parameters (?a - agent ?t - template ?pb - partB)
    :precondition (and
      (is_agent ?a)
      (is_template ?t)
      (is_partB ?pb)
      (holding_template ?a ?t)
      (template_needs_nailing ?t)
    )
    :effect (and
      (template_nailed_for_partB ?t ?pb)
    )
  )

  ; Renamed from predicate10-predicate1
  (:action prep-template-for-partB 
    :parameters (?a - agent ?t - template ?pb - partB)
    :precondition (and
      (is_agent ?a)
      (is_template ?t)
      (is_partB ?pb)
      (holding_template ?a ?t)
      (template_needs_partB_prep ?t)
    )
    :effect (and
      (template_prepped_for_partB ?t ?pb)
    )
  )

  ; Renamed from place-predicate3-predicate11s-predicate12
  (:action place-assembly 
    :parameters (?a - agent ?t - template ?pa1 - partA ?pa2 - partA ?pb - partB)
    :precondition (and
      (is_agent ?a)
      (is_template ?t)
      (is_partA ?pa1)
      (is_partA ?pa2)
      (is_partB ?pb)
      (agent_available ?a) ; Agent must be free
      (template_available ?t) ; Template must be available (put down)
      (template_welded_pair ?t ?pa1 ?pa2)
      (template_nailed_for_partB ?t ?pb)
      (template_prepped_for_partB ?t ?pb)
    )
    :effect (and
      (assembly_complete ?pa1 ?pa2 ?pb)
      ; (not (template_welded_pair ?t ?pa1 ?pa2)) ; Keep this state to allow placing same pair on multiple partB if needed (based on goal)
      (not (template_nailed_for_partB ?t ?pb)) ; Consume specific preparation for this partB
      (not (template_prepped_for_partB ?t ?pb)) ; Consume specific preparation for this partB
    )
  )
)
```