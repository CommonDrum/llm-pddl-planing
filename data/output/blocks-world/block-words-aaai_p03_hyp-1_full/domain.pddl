(:domain block-world
(:objects 
  M - Mother
  O - Object
  T - Table
  W - Wall
)
(:init 
  (not (on ?x ?y))
  (clear ?x)
  (clear ?y)
  (on M O)
  (on T W)
)
(:actions 
  (put-down :precondition (and (on ?a ?b) (not (on ?c ?d)))
               :effect-disjointness true
               :effect-empty-clear true
              )
  (pick-up :precondition (and (clear ?x) (clear ?y))
             :effect-disjointness true
             :effect-empty-clear false
            )
)