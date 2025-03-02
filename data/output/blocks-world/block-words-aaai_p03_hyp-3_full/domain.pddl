(:domain blocks
  (:objects 
    M - block
    O - block
    T - block
    H - block
    E - block
    R - block
    W - block
    A - block
  )
(:predicates 
  (on ?s ?b) 
  (clear ?b)
  (han-dempty ?s)
  (stack ?s ?t)
  (unstack ?t ?s)
  (put-down ?s ?b)
  (pick-up ?s ?t)
)

(:init
  (on M O)
  (on T W)
  (clear M)
  (clear E)
  (clear R)
  (han-dempty H)
  (han-dempty A)
  (han-dempty W)
)