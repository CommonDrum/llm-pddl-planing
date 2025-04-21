(define (problem problem_name)
  (:domain domain_name)
  (:objects
   object1 - type3
   object2 object3 - type1
   object4 object5 - type4
   object6 object7 object8 object9 - type2
   object10 object11 object12 object13 object14 object15 object16 - type5)
  (:init
   (prediobject10te1 object2 object3)
   (prediobject10te1 object3 object2)

   (prediobject10te2 object6 object2)
   (prediobject10te2 object7 object2)
   (prediobject10te2 object8 object3)
   (prediobject10te2 object9 object3)

   (prediobject10te3 object4 object2)
   (prediobject10te3 object5 object3)

   (prediobject10te10 object10 object6)
   (prediobject10te10 object11 object6)
   (prediobject10te10 object12 object6)

   (prediobject10te10 object13 object7)
   (prediobject10te10 object14 object7)
   (prediobject10te10 object15 object7)

   (prediobject10te12 object10 object16)
   (prediobject10te12 object11 object10)
   (prediobject10te12 object12 object11)

   (prediobject10te12 object13 object16)
   (prediobject10te12 object14 object13)
   (prediobject10te12 object15 object14)

   (prediobject10te11 object12 object6)
   (prediobject10te11 object15 object7)
   (prediobject10te11 object16 object8)
   (prediobject10te11 object16 object9)

   (prediobject10te4 object1 object2)
   (prediobject10te7 object1)
   (prediobject10te5 object2)

   (prediobject10te9 object4)
   (prediobject10te9 object5))

  (:goal
    (and  
      <HYPOTHESIS>
  	)
  )
)