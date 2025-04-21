```pddl
(define (domain kitchen)
  (:requirements :strips :typing :action-costs)

  (:types
    object ;; General type for all objects observed
  )

  (:predicates
    (predicate23) ;; Predicate present in the initial state
    (action1_effect_on ?o - object) ;; Predicate to mark effect of action1
    (action2_effect_on ?o - object) ;; Predicate to mark effect of action2
  )

  (:functions
    (total-cost) ;; Numeric fluent for cost tracking
  )

  (:action action1
    :parameters (?o - object)
    :precondition (predicate23) ;; Assumed precondition based on initial state
    :effect (and
              (action1_effect_on ?o)
              (increase (total-cost) 1)
            )
  )

  (:action action2
    :parameters (?o - object)
    :precondition (predicate23) ;; Assumed precondition based on initial state
    :effect (and
              (action2_effect_on ?o)
              (increase (total-cost) 1)
            )
  )
)
```