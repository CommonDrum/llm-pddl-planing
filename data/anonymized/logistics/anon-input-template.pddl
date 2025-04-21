(define (problem problem_name)
(:domain domain_name)
(:objects
 object1 - type8
 object2 object3 - type9
 object4 object5 object6 object7 object8 object9 - type10
 object10 object11 - type2
 object12 object13 - type7
 object14 object15 object16 object17 object18 object19 - type5)

(:init 
	(predicate2 object1 object3) (predicate2 object13 object7) (predicate2 object12 object5) 
	(predicate2 object19 object7) (predicate2 object18 object8) (predicate2 object17 object9)
	(predicate2 object16 object4) (predicate2 object15 object5) (predicate2 object14 object6)
	(predicate3-type2 object2 object11) (predicate3-type2 object7 object11) (predicate3-type2 object8 object11) (predicate3-type2 object9 object11)
	(predicate3-type2 object3 object10) (predicate3-type2 object4 object10) (predicate3-type2 object5 object10) (predicate3-type2 object6 object10)
)

(:goal (and 
	<HYPOTHESIS>
	)
)
)
