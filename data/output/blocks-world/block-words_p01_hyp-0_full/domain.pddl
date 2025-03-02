(:domain blocks-words
  (:objects 
    D R A W O E P C - block
  )
  (:init 
    (and 
      (not (on ?block ?table)) 
      (on ?board ?block) 
      (?board ?initial-block)
      (clear ?board)
      (stack ?board ?initial-block)
      (clear ?board ?initial-block)
      (on ?table ?block)
      (clear ?board ?initial-block)
    )
  )
  (:goal 
    (and 
      (not (on ?board ?block))
      (clear ?board ?initial-block)
      (stack ?board ?initial-block)
      (on ?table ?block)
    )
  )
)