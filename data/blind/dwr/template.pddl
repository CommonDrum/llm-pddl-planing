(define (problem dwrProblem)
  (:domain dwr)
  (:objects
   r1 - type3
   ?var6 ?var12 - type1
   ?var2 ?var7 - type4
   p1 q1 p2 q2 - type2
   ca cb cc cd ce cf pallet - type5)
  (:init
   (predicate6 ?var6 ?var12)
   (predicate6 ?var12 ?var6)

   (predicate12 p1 ?var6)
   (predicate12 q1 ?var6)
   (predicate12 p2 ?var12)
   (predicate12 q2 ?var12)

   (predicate4 ?var2 ?var6)
   (predicate4 ?var7 ?var12)

   (predicate3 ca p1)
   (predicate3 cb p1)
   (predicate3 cc p1)

   (predicate3 cd q1)
   (predicate3 ce q1)
   (predicate3 cf q1)

   (predicate9 ca pallet)
   (predicate9 cb ca)
   (predicate9 cc cb)

   (predicate9 cd pallet)
   (predicate9 ce cd)
   (predicate9 cf ce)

   (predicate2 cc p1)
   (predicate2 cf q1)
   (predicate2 pallet p2)
   (predicate2 pallet q2)

   (predicate8 r1 ?var6)
   (predicate10 r1)
   (predicate5 ?var6)

   (predicate1 ?var2)
   (predicate1 ?var7))

  (:goal
    (and  
      <HYPOTHESIS>
  	)
  )
)