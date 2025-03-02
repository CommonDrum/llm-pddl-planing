(:domain blocks
(:objects 
  block
  handle
  table
)
(:predicates 
  (not-on ?x ?y)
  (on ?x ?y)
  (clear ?x)
  (stack ?x ?y)
  (pick-up ?x ?y)
)
(:init 
  (not-on block table)
  (not-on handle table)
  (not-on block S)
  (not-on handle S)
  (clear S)
  (on A H)
  (clear U)
  (on S A)
  (clear R)
  (on T U)
  (clear K)
  (on C K)
  (clear C)
)