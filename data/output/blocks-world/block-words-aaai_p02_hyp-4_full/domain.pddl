(:domain blocks-words
  (:objects 
    H - block
    T - block
    A - block
    R - block
    U - block
    C - block
    S - block
    K - block
  )
  (:init 
    (on-table H)
    (on-table T)
    (on-table A)
    (on-table R)
    (on-table U)
    (on-table C)
    (on-table S)
    (on-table K)
    (not empty?)
  )
  (:actions 
    pick-up-?-?
    stack?-? ?
  )
)