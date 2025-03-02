(:domain blocks
(:objects 
block - block
table - table
hand - hand
man - man
)
(:predicates
(handle ?x . ?y)
(put-down ?x ?obj ?dest)
(pick-up ?x ?obj ?obj-new)
(stack ?x ?obj ?top)
(unstack ?x ?obj ?bottom)
 move ?x ?start ?end
)
(:init
(handempty)
(handonman)
(handontabletable)
(tableempty)
(tablenotempty)
(blocknotonmanblock)
(blocknotontabletable)
(blocknotondestblock)
)
(:actions 
  (handle . handle)
  (put-down-1 . put-down-1)
  (pick-up-1 . pick-up-1)
  (stack-1 . stack-1)
  (unstack-1 . unstack-1)
  (move-1 . move-1)
)