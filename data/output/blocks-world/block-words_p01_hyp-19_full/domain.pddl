(:domain blocks-words
(:objects 
  -block
)

(:init 
  (not (-block D))
  (not (-block O))
  (on-table -block D)
  (on-table -block A)
  (on-table -block C)
  (on-table -block E)
  (on-table -block P)
  (on-table -block W)
  (not (-block R))
)

(:goal 
  (and
    (on-table -block D)
    (not (-block O))
    (not (-block R))
  )
)