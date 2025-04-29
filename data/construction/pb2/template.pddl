(define (problem construction-problem2)
  (:domain construction-site)

 
  (:objects
    worker1
    worker2
    multitool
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
    (worker worker2)
    (hands-free worker1)
    (holds worker2 hammer1)
    (piece pieceA)
    (piece pieceB)
    (piece pieceC)
    (piece pieceD)
    (surface surface1)
    (surface surface2)
    (tool multitool)
    (tool hammer1)
    (drill multitool)
    (welder multitool)
    (hammer hammer1)
    (can-use-tool worker1 multitool)
    (can-use-tool worker1 hammer1)
    (can-use-tool worker2 hammer1)
    (available multitool)
  )


  (:goal
    (and
      (mounted pieceA pieceB surface1)
      (mounted pieceC pieceD surface2)
    )
  )
)
