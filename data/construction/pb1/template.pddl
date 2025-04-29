(define (problem construction-problem1)
  (:domain construction-site)

 
  (:objects
    worker1
    multitool
    surface1
    pieceA
    pieceB
  )


  (:init
    (worker worker1)
    (hands-free worker1)
    (piece pieceA)
    (piece pieceB)
    (surface surface1)
    (tool multitool)
    (hammer multitool)
    (drill multitool)
    (welder multitool)
    (can-use-tool worker1 multitool)
    (available multitool)
  )


  (:goal
    (and
      (mounted pieceA pieceB surface1)
    )
  )
)
