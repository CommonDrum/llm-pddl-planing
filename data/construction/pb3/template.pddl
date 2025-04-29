(define (problem construction-problem3)
  (:domain construction-site)

 
  (:objects
    worker1
    drill1
    welder1
    hammer1
    surface1
    surface2
    pieceA
    pieceB
    pieceC
    pieceD
  )


  (:init
    (worker worker1)
    (hands-free worker1)
    (piece pieceA)
    (piece pieceB)
    (piece pieceC)
    (piece pieceD)
    (surface surface1)
    (surface surface2)
    (tool hammer1)
    (tool drill1)
    (tool welder1)
    (drill drill1)
    (welder welder1)
    (hammer hammer1)
    (can-use-tool worker1 hammer1)
    (can-use-tool worker1 drill1)
    (can-use-tool worker1 welder1)
    (available hammer1)
    (available drill1)
    (available welder1)

  )


  (:goal
    (and
      (mounted pieceA pieceB surface1)
      (mounted pieceC pieceD surface2)
    )
  )
)
