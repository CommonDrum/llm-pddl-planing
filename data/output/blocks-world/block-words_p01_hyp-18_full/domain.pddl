(:domain blocks
(:objects 
  block - block 
  hand - hand 
)
(:init
  (not (on hand block))
)

(:objects 
  table - table 
  object - object 
)
(:init
  (not (on table object))
)

(:objects 
  floor - floor 
)
(:init
  (and (on floor block) 
       (or (on floor hand) (on table object)) 
       (clear hand) 
       (clear table) 
       (clear floor) 
       (not (on floor object))
       )
)

(:actions
  pick-up :parameters ([object object])
  :preconditions (and (not (on hand block)) (on floor object))
  :effects (and (not (on floor object)) (on hand object))

  drop :parameters ([object object])
  :preconditions (and (on hand object) (clear table))
  :effects (and (on table object) (not (on hand object)))
)

(:actions
  place :parameters ([table table] [object object])
  :preconditions (and (on table object) (not (on floor object)))
  :effects (and (on floor object) (clear table))

  move :parameters ([hand hand] [block block])
  :preconditions (and (on hand block))
  :effects (and (clear hand)))

(:actions
  stack :parameters ([object object] [table table])
  :preconditions (and (not (on table object)) (clear floor) )
  :effects (and (on table object) (clear floor)))

  unstack :parameters ([hand hand] [table table])
  :preconditions (and (on table object))
  :effects (and (clear hand)))
(:domain blocks
(:objects 
  block - block 
  hand - hand 
)
(:init
  (not (on hand block))
)

(:objects 
  table - table 
  object - object 
)
(:init
  (not (on table object))
)

(:objects 
  floor - floor 
)
(:init
  (and (on floor block) 
       (or (on floor hand) (on table object)) 
       (clear hand) 
       (clear table) 
       (clear floor) 
       (not (on floor object))
       )
)

(:actions
  pick-up :parameters ([object object])
  :preconditions (and (not (on hand block)) (on floor object))
  :effects (and (not (on floor object)) (on hand object))

  drop :parameters ([object object])
  :preconditions (and (on hand object) (clear table))
  :effects (and (on table object) (not (on hand object)))
)

(:actions
  place :parameters ([table table] [object object])
  :preconditions (and (on table object) (not (on floor object)))
  :effects (and (on floor object) (clear table))

  move :parameters ([hand hand] [block block])
  :preconditions (and (on hand block))
  :effects (and (clear hand)))

(:actions
  stack :parameters ([object object] [table table])
  :preconditions (and (not (on table object)) (clear floor) )
  :effects (and (on table object) (clear floor)))

  unstack :parameters ([hand hand] [table table])
  :preconditions (and (on table object))
  :effects (and (clear hand)))
(:domain blocks