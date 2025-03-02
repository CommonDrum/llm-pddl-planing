(:domain blocks-words
(:objects 
  D - block
  R - block
  A - block
  W - block
  O - block
  E - block
  P - block
  C - block
)
(:predicates 
  (hand-over ?block) ; takes the block from a place and puts it on top of another
  (clear ?place)      ; makes all blocks in a place empty
  (stack ?holder ?item) ; places an item on top of another
  (ontable ?holder)   ; holds a block or object
  (picks-up ?holder ?item) ; takes the item from the holder
)
(:init 
  (hand-over D R)
  (stack P O)
  (pick-ups P W)
  (clear E)
  (on A C)
))