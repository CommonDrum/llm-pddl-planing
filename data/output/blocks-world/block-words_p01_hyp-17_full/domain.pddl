(:domain blocks
(:objects 
  block - block
)
(:predicates
  (on ?x ?y)
  (clear ?y)
  (stack ?x ?z)
  (pick-up ?x ?y)
  (unstack ?x ?y)
  (put-down ?x)
)
(:init 
  (clear block)
)
(:action pick-up :parameters (?block ?item)
:preconditions (and (on ?block ?item) (not (pick-up ?block ?item)))
:effects (and (on ?block ?item) (clear ?item)))
(:action unstack :parameters (?block ?item)
:preconditions (and (on ?block ?item) (not (unstack ?block ?item)))
:effects (clear item))
(:action stack :parameters (?x ?y)
:preconditions (and (clear ?y) (not (stack ?x ?y)))
:effects (on ?x ?y))
(:action put-down :parameters (?block ?item)
:preconditions (and (on ?block ?item) (not (put-down ?block ?item)))
:effects (pick-up ?block ?item))