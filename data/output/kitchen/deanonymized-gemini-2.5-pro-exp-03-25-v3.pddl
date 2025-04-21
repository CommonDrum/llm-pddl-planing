(define (domain kitchen)
  (:requirements :strips :typing :action-costs)

  (:types
    oobbjj ;; General type for all oobbjjs observed
  )

  (:predicates
    (dummy) ;; Predicate present in the initial state
    (action1_effect_on ?o - oobbjj) ;; Predicate to mark effect of TAKE
    (action2_effect_on ?o - oobbjj) ;; Predicate to mark effect of USE
  )

  (:functions
    (total-cost) ;; Numeric fluent for cost tracking
  )

  (:action TAKE
    :parameters (?o - oobbjj)
    :precondition (dummy) ;; Assumed precondition based on initial state
    :effect (and
              (action1_effect_on ?o)
              (increase (total-cost) 1)
            )
  )

  (:action USE
    :parameters (?o - oobbjj)
    :precondition (dummy) ;; Assumed precondition based on initial state
    :effect (and
              (action2_effect_on ?o)
              (increase (total-cost) 1)
            )
  )
)
