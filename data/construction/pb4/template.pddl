(define (problem construction-problem4)
  (:domain construction-site)

 
  (:objects
    worker1
    worker2
    worker3
    worker4
    hammer1
    welder1
    drill1
    surface1
    surface2
    pieceA
    pieceB
    pieceC
    pieceD
  )


  (:init
    (worker worker1)
    (worker worker2)
    (worker worker3)
    (worker worker4)
    (hands-free worker1)
    (hands-free worker2)
    (hands-free worker3)
    (hands-free worker4)
    (piece pieceA)
    (piece pieceB)
    (piece pieceC)
    (piece pieceD)
    (surface surface1)
    (surface surface2)
    (tool welder1)
    (tool hammer1)
    (tool drill1)
    (drill drill1)
    (welder welder1)
    (hammer hammer1)
    (can-use-tool worker1 hammer1)
    (can-use-tool worker2 drill1)
    (can-use-tool worker3 welder1)
    (available hammer1)
    (available welder1)
    (available drill1)
  )


  (:goal
    (and
      (mounted pieceA pieceB surface1)
      (mounted pieceC pieceD surface2)
    )
  )
)
