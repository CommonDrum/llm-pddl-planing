(define (problem construction-problem4)
  (:domain construction-site)

 
  (:objects
    object1
    object2
    object3
    object4
    object5
    object6
    object7
    object8
    object9
    object10
    object11
    object12
    object13
  )


  (:init
    (predicate6 object1)
    (predicate6 object2)
    (predicate13 object1)
    (predicate13 object2)
    (predicate11 object8)
    (predicate11 object9)
    (predicate11 object10)
    (predicate11 object11)
    (predicate11 object12)
    (predicate11 object13)
    (predicate12 object5)
    (predicate12 object6)
    (predicate12 object7)
    (predicate7 object3)
    (predicate7 object4)
    (predicate10 object3)
    (predicate8 object3)
    (predicate9 object3)
    (predicate10 object4)
    (predicate8 object4)
    (predicate9 object4)
    (predicate4 object1 object3)
    (predicate4 object2 object4)
    (predicate14 object3)
    (predicate14 object4)
  )


  (:goal
    (and
      (predicate5 object8 object9 object5)
      (predicate5 object10 object11 object6)
      (predicate5 object10 object11 object7)
    )
  )
)
