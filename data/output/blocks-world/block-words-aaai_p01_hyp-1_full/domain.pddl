(:domain blocks
(:objects 
  block - block
  hand - hand
)
(:predicates
  (hold ?block ?hand)
  (drop ?block ?hand)
  (on ?block ?object)
  (clear ?block)
)
(:init
  (on D hand)
  (clear D)
)
(:action pick-up
  :parameters (?block ?hand)
  :preconditions (and (not (clear ?block)) (on ?block ?hand))
  :effects (and (clear ?block) (not (on ?block ?hand)))
)
(:action put-down
  :parameters (?block ?hand)
  :preconditions (and (clear ?block) (on ?block ?hand))
  :effects (and (on ?block ?hand) (not (clear ?block)))
)
:)