(:domain blocks
(:objects 
  block D R A W O E P C
)

(:init
  (and 
    (on-table D)
    (on-table A)
    (on-table C)
    (on-table E)
    (on-table P)
    (on-table W)
  )
)

(:goal
  (not
    (on-table D)
    (on-table A)
    (on-table C)
    (on-table E)
    (on-table P)
    (on-table W)
  )
)