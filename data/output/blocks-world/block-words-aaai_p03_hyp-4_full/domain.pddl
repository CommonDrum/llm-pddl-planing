(:domain blocks
  (:objects 
    M O T H E R W A - block
  )
  (:init 
    (and
      (han-dempty?)
      (clear M)
      (on M O)
      (on-table O)
      (clear E)
      (on-table E)
      (clear T)
      (on T W)
      (on-table W)
      (clear H)
      (on-table H)
      (clear R)
      (on R A)
      (on-table A)
    )
  )
  (:goal
    (and 
      (not (han-dempty?))
      (or (on M O) (on-table E) (on T W) (on R A))
    )
  )
)

(:init 
  (clear W)
  (clear H)
  (clear R)
  (on R A)
)

(:goal
  (and 
    (not (on R A))
    (or (on M O) (on-table E) (on T W) (on-table H) (on-table W) (on-table R))
  )
)