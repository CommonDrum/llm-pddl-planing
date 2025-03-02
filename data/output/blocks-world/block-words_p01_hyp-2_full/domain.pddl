(:domain blocks_domain
(:objects 
  block D R A W O E P C - 
)

(:predicates 
  (initialize-table ?block ?table)
  (clear-table ?block ?table)
  (on-table ?block ?table)
  (on ?block ?other-block)
  (remove ?block ?table)
  (add ?block ?table)
  (stack ?block ?top-block)
  (unstack ?block ?bottom-block)
)

(:init 
  (initialize-table D P)
  (clear-table R)
  (on-table E P)
  (clear-table W)
  (add D P)
)

(:goal 
  (remove W C)