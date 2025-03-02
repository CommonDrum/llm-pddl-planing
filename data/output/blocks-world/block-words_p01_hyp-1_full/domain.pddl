(:domain blocks
(:objects 
  block - block
  table - table
)
(:requirements 
  :strips 
)
(:predicates 
  (not ?a ?b)
  (on ?x ?y)
  (clear ?x)
  (stacked ?x ?y)
  (piled-on ?x ?y)
  (on-table ?x)
  (on-block ?x)
)
(:actions 
  (put-down ?block ?table) 
  (pick-up ?block)
  (move-to ?x ?y)
))
(:init 
  (not (on-table table)) 
  (clear table)
  (clear block)
)
(:goal 
  (and
    (stacked R A)
  )
))