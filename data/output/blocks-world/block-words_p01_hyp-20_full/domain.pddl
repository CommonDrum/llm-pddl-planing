(:domain blocks-words
(:objects 
  -block 
)
(:predicates 
  (not (-block x)) 
  (=x y) 
  (=p q) 
  (=a b) 
  (=d e) 
  (=r g) 
  (=w h) 
  (=e i) 
  (=c j)
)
(:init
  (and
    (not (-block D))
    (not (-block R))
    (not (-block A))
    (not (-block W))
    (not (-block E))
    (not (-block C))
)
(:action pick-up
  :parameters ([x block])
  :preconditions (and (=x y))
  :effects (and (=y z) (not (=z x)))
)
(:action put-down
  :parameters ([x block])
  :preconditions (and (=x y))
  :effects (and (not (=y x)) (=y z))
)
(:action unstack
  :parameters ([x block [y block]])
  :preconditions (and (=y z))
  :effects (and (not (=z x)) (=z y)))
(:action stack
  :parameters ([x block [y block]])
  :preconditions (and (=x y))
  :effects (and (=y z) (not (=z x))))
)