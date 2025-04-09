(define (problem dwrProblem)
  (:domain dwr)
  (:objects
   object1 - type3
   object2 object3 - type1
   object4 object5 - type4
   object6 object7 object8 object9 - type2
   object10 object11 object12 object13 object14 object15 object16 - type5)
  (:init
   (predicate1 object2 object3)
   (predicate1 object3 object2)

   (predicate2 object6 object2)
   (predicate2 object7 object2)
   (predicate2 object8 object3)
   (predicate2 object9 object3)

   (predicate3 object4 object2)
   (predicate3 object5 object3)

   (predicate10 object10 object6)
   (predicate10 object11 object6)
   (predicate10 object12 object6)

   (predicate10 object13 object7)
   (predicate10 object14 object7)
   (predicate10 object15 object7)

   (predicate12 object10 object16)
   (predicate12 object11 object10)
   (predicate12 object12 object11)

   (predicate12 object13 object16)
   (predicate12 object14 object13)
   (predicate12 object15 object14)

   (predicate11 object12 object6)
   (predicate11 object15 object7)
   (predicate11 object16 object8)
   (predicate11 object16 object9)

   (predicate4 object1 object2)
   (predicate7 object1)
   (predicate5 object2)

   (predicate9 object4)
   (predicate9 object5))

  (:goal
    (and  
      <HYPOTHESIS>
  	)
  )
)