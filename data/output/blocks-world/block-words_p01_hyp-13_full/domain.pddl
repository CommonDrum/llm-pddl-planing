(:domain blocks
  (:objects 
    block - block 
    table - table 
    stack- E - stack-E 
    stack- W - stack-W 
    stack- O - stack-O 
    stack- R - stack-R 
    stack- D - stack-D 
    stack- P - stack-P 
  )
  (:predicates
    (stack ?S ?O)
    (on ?T ?O)
    (clear ?O)
    (on-table ?O ?T)
    (on-table ?T)
    (hansempty)
    (push ?S ?O ?T)
    (drop ?S ?O)
  )
  (:actions
    (stack-E R)
    (put-down R)
    (pick-up E)
    (stack-W E)
    (pick-up W)
    (stack-O W)
    (pick-up P)
    (stack-P O)
  )
  (:init
    (hansempty)
    (on-table O table)
    (clear R)
    (on R p)
    (on-table P table)
    (clear E)
    (on-table E table)
    (clear D)
    (on D A)
    (on A C)
    (on-table C table)
    (clear W)
    (on-table W table)
  )
  (:goal (and
           (stack-R p)
           (stack-W e)
           (stack-O w)
           (stack-D a)
          ))