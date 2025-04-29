(define (problem construction-problem4)
  (:domain construction-site)

 
  (:objects
    worker1
    worker2
    multitool1
    multitool2
    surface1
    surface2
    surface3
    pieceA
    pieceB
    pieceC
    pieceD
    pieceE
    pieceF
  )


  (:init
    (worker worker1)
    (worker worker2)
    (hands-free worker1)
    (hands-free worker2)
    (piece pieceA)
    (piece pieceB)
    (piece pieceC)
    (piece pieceD)
    (piece pieceE)
    (piece pieceF)
    (surface surface1)
    (surface surface2)
    (surface surface3)
    (tool multitool1)
    (tool multitool2)
    (drill multitool1)
    (welder multitool1)
    (hammer multitool1)
    (drill multitool2)
    (welder multitool2)
    (hammer multitool2)
    (can-use-tool worker1 multitool1)
    (can-use-tool worker2 multitool2)
    (available multitool1)
    (available multitool2)
  )


  (:goal
    (and
      (mounted pieceA pieceB surface1)
      (mounted pieceC pieceD surface2)
      (mounted pieceC pieceD surface3)
    )
  )
)
