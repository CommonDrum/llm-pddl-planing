(define (problem dwrProblem)
  (:domain dwr)
  (:objects
   r1 - type3
   l1 l2 - type1
   k1 k2 - type4
   p1 q1 p2 q2 - type2
   ca cb cc cd ce cf pallet - type5)
  (:init
   (predicate6 l1 l2)
   (predicate6 l2 l1)

   (predicate1 p1 l1)
   (predicate1 q1 l1)
   (predicate1 p2 l2)
   (predicate1 q2 l2)

   (predicate5 k1 l1)
   (predicate5 k2 l2)

   (predicate11 ca p1)
   (predicate11 cb p1)
   (predicate11 cc p1)

   (predicate11 cd q1)
   (predicate11 ce q1)
   (predicate11 cf q1)

   (predicate12 ca pallet)
   (predicate12 cb ca)
   (predicate12 cc cb)

   (predicate12 cd pallet)
   (predicate12 ce cd)
   (predicate12 cf ce)

   (predicate4 cc p1)
   (predicate4 cf q1)
   (predicate4 pallet p2)
   (predicate4 pallet q2)

   (predicate9 r1 l1)
   (predicate7 r1)
   (predicate10 l1)

   (predicate2 k1)
   (predicate2 k2))

  (:goal
    (and  
      <HYPOTHESIS>
  	)
  )
)