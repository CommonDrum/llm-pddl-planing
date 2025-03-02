(:domain blocks
  (:types block)
  (:predicates 
    (stack ?block ?table)
    (unstack ?block ?table)
    (pick-up ?block ?object)
    (put-down ?block)
    (on ?block ?table)
    (clear ?table)
  )
  (:init 
    (on D A)
    (on R P)
    (on O E)
    (on W C)
  )
)