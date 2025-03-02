(:domain blocks
  (:objects 
    D - block
    R - block
    A - block
    W - block
    E - block
    P - block
    C - block
  )
  (:init 
    (not (on ?x D))
    (clear ?p)
    (clear ?r)
    (clear ?e)
    (clear ?d)
    (clear ?c)
    (on ?p R)
    (on ?a D)
    (on ?d A)
    (on ?c C)
  )
)