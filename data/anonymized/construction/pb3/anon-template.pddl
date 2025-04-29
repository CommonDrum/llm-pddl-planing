(define (problem construction-problem3)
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
  )


  (:init
    (predicate6 object1)
    (predicate13 object1)
    (predicate11 object7)
    (predicate11 object8)
    (predicate11 object9)
    (predicate11 object10)
    (predicate12 object5)
    (predicate12 object6)
    (predicate7 object4)
    (predicate7 object2)
    (predicate7 object3)
    (predicate10 object2)
    (predicate8 object3)
    (predicate9 object4)
    (predicate4 object1 object4)
    (predicate4 object1 object2)
    (predicate4 object1 object3)
    (predicate14 object4)
    (predicate14 object2)
    (predicate14 object3)

  )


  (:goal
    (and
      (predicate5 object7 object8 object5)
      (predicate5 object9 object10 object6)
    )
  )
)
