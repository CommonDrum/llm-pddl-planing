(:domain blocks
  (:objects 
    block - block
    table - table
  )
  (:init 
    (not-on-table block)
    on-table table
  )
  (:action unstack :parameters (block1 block2) :preconditions (and (on-table block1) (not-on-table block2)) :effects (not (on-table block1)) (on-table block2))
  (:action stack :parameters (block1 block2) :preconditions (not (on-table block1)) (on-table block2)) :effects (on-table block1) (not (on-table block2)))
  (:action put-down :parameters (block) :preconditions (on-table block) ) :effects (not (on-table block)))
  (:action pick-up :parameters (block) :preconditions (not (on-table block)) :effects (on-table block))
  (:action move :parameters (table1 table2) :preconditions (on-table table1) (not(on-table table2))) :effects (not (on-table table1)) (on-table table2))
  (:goal 
    (and (on-table D)
      (on-table A)
      (on-table C)
      (on-table W)
      (on-table R))
  )