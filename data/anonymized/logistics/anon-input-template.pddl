(define (problem logisticstype1604type160)
(:domain logistics)
(:objects
 apn1 - type11
 apt1 apt2 - type14
 pos21 pos22 pos23 pos11 pos12 pos13 - type15
 cit2 cit1 - type1
 tru2 tru1 - type10
 obj23 obj22 obj21 obj13 obj12 obj11 - type6)

(:init 
	(predicate2 apn1 apt2) (predicate2 tru1 pos11) (predicate2 tru2 pos22) 
	(predicate2 obj11 pos11) (predicate2 obj12 pos12) (predicate2 obj13 pos13)
	(predicate2 obj21 pos21) (predicate2 obj22 pos22) (predicate2 obj23 pos23)
	(intype16type1 apt1 cit1) (intype16type1 pos11 cit1) (intype16type1 pos12 cit1) (intype16type1 pos13 cit1)
	(intype16type1 apt2 cit2) (intype16type1 pos21 cit2) (intype16type1 pos22 cit2) (intype16type1 pos23 cit2)
)

(:goal (and 
	<HYPOTHESIS>
	)
)
)
