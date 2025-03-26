(define (problem ipc-grid-10-10-10)

(:domain grid)
(:objects
place_0_0
place_0_1
place_0_2
place_0_3
place_0_4
place_0_5
place_0_6
place_0_7
place_0_8
place_0_9
place_1_0
place_1_1
place_1_2
place_1_3
place_1_4
place_1_5
place_1_6
place_1_7
place_1_8
place_1_9
place_2_0
place_2_1
place_2_2
place_2_3
place_2_4
place_2_5
place_2_6
place_2_7
place_2_8
place_2_9
place_3_0
place_3_1
place_3_2
place_3_3
place_3_4
place_3_5
place_3_6
place_3_7
place_3_8
place_3_9
place_4_0
place_4_1
place_4_2
place_4_3
place_4_4
place_4_5
place_4_6
place_4_7
place_4_8
place_4_9
place_5_0
place_5_1
place_5_2
place_5_3
place_5_4
place_5_5
place_5_6
place_5_7
place_5_8
place_5_9
place_6_0
place_6_1
place_6_2
place_6_3
place_6_4
place_6_5
place_6_6
place_6_7
place_6_8
place_6_9
place_7_0
place_7_1
place_7_2
place_7_3
place_7_4
place_7_5
place_7_6
place_7_7
place_7_8
place_7_9
place_8_0
place_8_1
place_8_2
place_8_3
place_8_4
place_8_5
place_8_6
place_8_7
place_8_8
place_8_9
place_9_0
place_9_1
place_9_2
place_9_3
place_9_4
place_9_5
place_9_6
place_9_7
place_9_8
place_9_9
- type1
key_0
key_1
key_2
key_3
key_4
key_5
key_6
key_7
key_8
key_9
key_10
key_11
key_12
key_13
key_14
key_15
- type3
shape_0
shape_1
shape_2
shape_3
shape_4
shape_5
shape_6
shape_7
shape_8
shape_9
shape_10
shape_11
shape_12
shape_13
shape_14
shape_15
- type2
)
(:init
(predicate6-robot place_0_0)
(predicate3 place_0_0 place_0_1) (predicate3 place_0_0 place_1_0)
(predicate3 place_0_1 place_0_0) (predicate3 place_0_1 place_0_2) (predicate3 place_0_1 place_1_1)
(predicate3 place_0_2 place_0_1) (predicate3 place_0_2 place_0_3) (predicate3 place_0_2 place_1_2)
(predicate3 place_0_3 place_0_2) (predicate3 place_0_3 place_0_4) (predicate3 place_0_3 place_1_3)
(predicate3 place_0_4 place_0_3) (predicate3 place_0_4 place_0_5)
(predicate3 place_0_5 place_0_4) (predicate3 place_0_5 place_0_6) (predicate3 place_0_5 place_1_5)
(predicate3 place_0_6 place_0_5) (predicate3 place_0_6 place_0_7) (predicate3 place_0_6 place_1_6)
(predicate3 place_0_7 place_0_6) (predicate3 place_0_7 place_0_8)
(predicate3 place_0_8 place_0_7) (predicate3 place_0_8 place_0_9) (predicate3 place_0_8 place_1_8)
(predicate3 place_0_9 place_0_8)
(predicate3 place_1_0 place_1_1) (predicate3 place_1_0 place_0_0) (predicate3 place_1_0 place_2_0)
(predicate3 place_1_1 place_1_0) (predicate3 place_1_1 place_1_2) (predicate3 place_1_1 place_0_1)
(predicate3 place_1_2 place_1_1) (predicate3 place_1_2 place_1_3) (predicate3 place_1_2 place_0_2)
(predicate3 place_1_3 place_1_2) (predicate3 place_1_3 place_1_4) (predicate3 place_1_3 place_0_3)
(predicate3 place_1_4 place_1_3) (predicate3 place_1_4 place_1_5)
(predicate3 place_1_5 place_1_4) (predicate3 place_1_5 place_1_6) (predicate3 place_1_5 place_0_5)
(predicate3 place_1_6 place_1_5) (predicate3 place_1_6 place_1_7) (predicate3 place_1_6 place_0_6)
(predicate3 place_1_7 place_1_6) (predicate3 place_1_7 place_1_8)
(predicate3 place_1_8 place_1_7) (predicate3 place_1_8 place_1_9) (predicate3 place_1_8 place_0_8)
(predicate3 place_1_9 place_1_8)
(predicate3 place_2_0 place_2_1) (predicate3 place_2_0 place_1_0) (predicate3 place_2_0 place_3_0)
(predicate3 place_2_1 place_2_0) (predicate3 place_2_1 place_2_2) (predicate3 place_2_1 place_3_1)
(predicate3 place_2_2 place_2_1) (predicate3 place_2_2 place_2_3)
(predicate3 place_2_3 place_2_2) (predicate3 place_2_3 place_2_4) (predicate3 place_2_3 place_3_3)
(predicate3 place_2_4 place_2_3) (predicate3 place_2_4 place_2_5)
(predicate3 place_2_5 place_2_4) (predicate3 place_2_5 place_2_6)
(predicate3 place_2_6 place_2_5) (predicate3 place_2_6 place_2_7) (predicate3 place_2_6 place_3_6)
(predicate3 place_2_7 place_2_6) (predicate3 place_2_7 place_2_8)
(predicate3 place_2_8 place_2_7) (predicate3 place_2_8 place_2_9) (predicate3 place_2_8 place_3_8)
(predicate3 place_2_9 place_2_8)
(predicate3 place_3_0 place_3_1) (predicate3 place_3_0 place_2_0) (predicate3 place_3_0 place_4_0)
(predicate3 place_3_1 place_3_0) (predicate3 place_3_1 place_3_2) (predicate3 place_3_1 place_2_1)
(predicate3 place_3_2 place_3_1) (predicate3 place_3_2 place_3_3)
(predicate3 place_3_3 place_3_2) (predicate3 place_3_3 place_3_4) (predicate3 place_3_3 place_2_3)
(predicate3 place_3_4 place_3_3) (predicate3 place_3_4 place_3_5)
(predicate3 place_3_5 place_3_4) (predicate3 place_3_5 place_3_6)
(predicate3 place_3_6 place_3_5) (predicate3 place_3_6 place_3_7) (predicate3 place_3_6 place_2_6)
(predicate3 place_3_7 place_3_6) (predicate3 place_3_7 place_3_8)
(predicate3 place_3_8 place_3_7) (predicate3 place_3_8 place_3_9) (predicate3 place_3_8 place_2_8)
(predicate3 place_3_9 place_3_8)
(predicate3 place_4_0 place_4_1) (predicate3 place_4_0 place_3_0) (predicate3 place_4_0 place_5_0)
(predicate3 place_4_1 place_4_0) (predicate3 place_4_1 place_4_2)
(predicate3 place_4_2 place_4_1) (predicate3 place_4_2 place_4_3) (predicate3 place_4_2 place_5_2)
(predicate3 place_4_3 place_4_2) (predicate3 place_4_3 place_4_4)
(predicate3 place_4_4 place_4_3) (predicate3 place_4_4 place_4_5) (predicate3 place_4_4 place_5_4)
(predicate3 place_4_5 place_4_4) (predicate3 place_4_5 place_4_6)
(predicate3 place_4_6 place_4_5) (predicate3 place_4_6 place_4_7) (predicate3 place_4_6 place_5_6)
(predicate3 place_4_7 place_4_6) (predicate3 place_4_7 place_4_8)
(predicate3 place_4_8 place_4_7) (predicate3 place_4_8 place_4_9)
(predicate3 place_4_9 place_4_8)
(predicate3 place_5_0 place_5_1) (predicate3 place_5_0 place_4_0) (predicate3 place_5_0 place_6_0)
(predicate3 place_5_1 place_5_0) (predicate3 place_5_1 place_5_2)
(predicate3 place_5_2 place_5_1) (predicate3 place_5_2 place_5_3) (predicate3 place_5_2 place_4_2)
(predicate3 place_5_3 place_5_2) (predicate3 place_5_3 place_5_4)
(predicate3 place_5_4 place_5_3) (predicate3 place_5_4 place_5_5) (predicate3 place_5_4 place_4_4)
(predicate3 place_5_5 place_5_4) (predicate3 place_5_5 place_5_6)
(predicate3 place_5_6 place_5_5) (predicate3 place_5_6 place_5_7) (predicate3 place_5_6 place_4_6)
(predicate3 place_5_7 place_5_6) (predicate3 place_5_7 place_5_8)
(predicate3 place_5_8 place_5_7) (predicate3 place_5_8 place_5_9)
(predicate3 place_5_9 place_5_8)
(predicate3 place_6_0 place_6_1) (predicate3 place_6_0 place_5_0) (predicate3 place_6_0 place_7_0)
(predicate3 place_6_1 place_6_0) (predicate3 place_6_1 place_6_2)
(predicate3 place_6_2 place_6_1) (predicate3 place_6_2 place_6_3) (predicate3 place_6_2 place_7_2)
(predicate3 place_6_3 place_6_2) (predicate3 place_6_3 place_6_4) (predicate3 place_6_3 place_7_3)
(predicate3 place_6_4 place_6_3) (predicate3 place_6_4 place_6_5)
(predicate3 place_6_5 place_6_4) (predicate3 place_6_5 place_6_6) (predicate3 place_6_5 place_7_5)
(predicate3 place_6_6 place_6_5) (predicate3 place_6_6 place_6_7) (predicate3 place_6_6 place_7_6)
(predicate3 place_6_7 place_6_6) (predicate3 place_6_7 place_6_8) (predicate3 place_6_7 place_7_7)
(predicate3 place_6_8 place_6_7) (predicate3 place_6_8 place_6_9)
(predicate3 place_6_9 place_6_8)
(predicate3 place_7_0 place_7_1) (predicate3 place_7_0 place_6_0) (predicate3 place_7_0 place_8_0)
(predicate3 place_7_1 place_7_0) (predicate3 place_7_1 place_7_2)
(predicate3 place_7_2 place_7_1) (predicate3 place_7_2 place_7_3) (predicate3 place_7_2 place_6_2)
(predicate3 place_7_3 place_7_2) (predicate3 place_7_3 place_7_4) (predicate3 place_7_3 place_6_3)
(predicate3 place_7_4 place_7_3) (predicate3 place_7_4 place_7_5)
(predicate3 place_7_5 place_7_4) (predicate3 place_7_5 place_7_6) (predicate3 place_7_5 place_6_5)
(predicate3 place_7_6 place_7_5) (predicate3 place_7_6 place_7_7) (predicate3 place_7_6 place_6_6)
(predicate3 place_7_7 place_7_6) (predicate3 place_7_7 place_7_8) (predicate3 place_7_7 place_6_7)
(predicate3 place_7_8 place_7_7) (predicate3 place_7_8 place_7_9)
(predicate3 place_7_9 place_7_8)
(predicate3 place_8_0 place_8_1) (predicate3 place_8_0 place_7_0) (predicate3 place_8_0 place_9_0)
(predicate3 place_8_1 place_8_0) (predicate3 place_8_1 place_8_2)
(predicate3 place_8_2 place_8_1) (predicate3 place_8_2 place_8_3) (predicate3 place_8_2 place_9_2)
(predicate3 place_8_3 place_8_2) (predicate3 place_8_3 place_8_4)
(predicate3 place_8_4 place_8_3) (predicate3 place_8_4 place_8_5) (predicate3 place_8_4 place_9_4)
(predicate3 place_8_5 place_8_4) (predicate3 place_8_5 place_8_6)
(predicate3 place_8_6 place_8_5) (predicate3 place_8_6 place_8_7)
(predicate3 place_8_7 place_8_6) (predicate3 place_8_7 place_8_8) (predicate3 place_8_7 place_9_7)
(predicate3 place_8_8 place_8_7) (predicate3 place_8_8 place_8_9) (predicate3 place_8_8 place_9_8)
(predicate3 place_8_9 place_8_8)
(predicate3 place_9_0 place_9_1) (predicate3 place_9_0 place_8_0)
(predicate3 place_9_1 place_9_0) (predicate3 place_9_1 place_9_2)
(predicate3 place_9_2 place_9_1) (predicate3 place_9_2 place_9_3) (predicate3 place_9_2 place_8_2)
(predicate3 place_9_3 place_9_2) (predicate3 place_9_3 place_9_4)
(predicate3 place_9_4 place_9_3) (predicate3 place_9_4 place_9_5) (predicate3 place_9_4 place_8_4)
(predicate3 place_9_5 place_9_4) (predicate3 place_9_5 place_9_6)
(predicate3 place_9_6 place_9_5) (predicate3 place_9_6 place_9_7)
(predicate3 place_9_7 place_9_6) (predicate3 place_9_7 place_9_8) (predicate3 place_9_7 place_8_7)
(predicate3 place_9_8 place_9_7) (predicate3 place_9_8 place_9_9) (predicate3 place_9_8 place_8_8)
(predicate3 place_9_9 place_9_8)
(predicate4 place_0_0)
(predicate4 place_0_1)
(predicate4 place_0_2)
(predicate4 place_0_3)
(predicate4 place_0_4)
(predicate2 place_0_5) (predicate5-type2 place_0_5 shape_7)
(predicate2 place_0_6) (predicate5-type2 place_0_6 shape_0)
(predicate4 place_0_7)
(predicate4 place_0_8)
(predicate4 place_0_9)
(predicate4 place_1_0)
(predicate4 place_1_1)
(predicate4 place_1_2)
(predicate4 place_1_3)
(predicate4 place_1_4)
(predicate4 place_1_5)
(predicate4 place_1_6)
(predicate4 place_1_7)
(predicate4 place_1_8)
(predicate4 place_1_9)
(predicate4 place_2_0)
(predicate4 place_2_1)
(predicate2 place_2_2) (predicate5-type2 place_2_2 shape_9)
(predicate4 place_2_3)
(predicate4 place_2_4)
(predicate4 place_2_5)
(predicate2 place_2_6) (predicate5-type2 place_2_6 shape_3)
(predicate2 place_2_7) (predicate5-type2 place_2_7 shape_5)
(predicate4 place_2_8)
(predicate4 place_2_9)
(predicate4 place_3_0)
(predicate4 place_3_1)
(predicate4 place_3_2)
(predicate4 place_3_3)
(predicate4 place_3_4)
(predicate4 place_3_5)
(predicate4 place_3_6)
(predicate2 place_3_7) (predicate5-type2 place_3_7 shape_4)
(predicate4 place_3_8)
(predicate4 place_3_9)
(predicate4 place_4_0)
(predicate4 place_4_1)
(predicate4 place_4_2)
(predicate4 place_4_3)
(predicate4 place_4_4)
;(predicate4 place_4_5)
(predicate2 place_4_5) (predicate5-type2 place_4_5 shape_14)
(predicate4 place_4_6)
(predicate4 place_4_7)
(predicate4 place_4_8)
(predicate4 place_4_9)
(predicate4 place_5_0)
(predicate4 place_5_1)
(predicate2 place_5_2) (predicate5-type2 place_5_2 shape_8)
(predicate4 place_5_3)
(predicate4 place_5_4)
(predicate4 place_5_5)
(predicate4 place_5_6)
;(predicate4 place_5_7)
(predicate2 place_5_7) (predicate5-type2 place_5_7 shape_12)
(predicate4 place_5_8)
(predicate4 place_5_9)
;(predicate4 place_6_0)
(predicate2 place_6_0) (predicate5-type2 place_6_0 shape_10)
(predicate4 place_6_1)
(predicate4 place_6_2)
(predicate4 place_6_3)
(predicate4 place_6_4)
(predicate4 place_6_5)
(predicate4 place_6_6)
(predicate4 place_6_7)
(predicate4 place_6_8)
(predicate4 place_6_9)
(predicate4 place_7_0)
;(predicate4 place_7_1)
(predicate2 place_7_1) (predicate5-type2 place_7_1 shape_13)
(predicate4 place_7_2)
(predicate4 place_7_3)
(predicate4 place_7_4)
(predicate4 place_7_5)
(predicate4 place_7_6)
(predicate4 place_7_7)
(predicate4 place_7_8)
(predicate4 place_7_9)
(predicate4 place_8_0)
(predicate2 place_8_1) (predicate5-type2 place_8_1 shape_2)
(predicate4 place_8_2)
(predicate2 place_8_3) (predicate5-type2 place_8_3 shape_6)
(predicate4 place_8_4)
(predicate4 place_8_5)
(predicate4 place_8_6)
(predicate4 place_8_7)
(predicate4 place_8_8)
(predicate4 place_8_9)
(predicate4 place_9_0)
(predicate4 place_9_1)
(predicate4 place_9_2)
(predicate2 place_9_3) (predicate5-type2 place_9_3 shape_1)
(predicate4 place_9_4)
(predicate4 place_9_5)
;(predicate4 place_9_6)
(predicate2 place_9_6) (predicate5-type2 place_9_6 shape_11)
(predicate4 place_9_7)
(predicate4 place_9_8)
(predicate4 place_9_9)
(predicate6 key_0 place_0_0)
(type3-type2 key_0 shape_0)
(predicate6 key_1 place_9_0)
(type3-type2 key_1 shape_1)
(predicate6 key_2 place_7_0)
(type3-type2 key_2 shape_2)
(predicate6 key_3 place_9_0)
(type3-type2 key_3 shape_3)
(predicate6 key_4 place_6_0)
(type3-type2 key_4 shape_4)
(predicate6 key_5 place_9_0)
(type3-type2 key_5 shape_5)
(predicate6 key_6 place_2_0)
(type3-type2 key_6 shape_6)
(predicate6 key_7 place_5_0)
(type3-type2 key_7 shape_7)
(predicate6 key_8 place_7_0)
(type3-type2 key_8 shape_8)
(predicate6 key_9 place_7_0)
(type3-type2 key_9 shape_9)

(type3-type2 key_10 shape_10)
(predicate6 key_10 place_2_3)

(type3-type2 key_11 shape_11)
(predicate6 key_11 place_3_8)

(type3-type2 key_12 shape_12)
(predicate6 key_12 place_2_5)

(type3-type2 key_13 shape_13)
(predicate6 key_13 place_6_9)

(type3-type2 key_14 shape_14)
(predicate6 key_14 place_8_1)

(type3-type2 key_15 shape_15)
(predicate6 key_15 place_7_5)
)
(:goal
(and 
      <HYPOTHESIS>
)
))