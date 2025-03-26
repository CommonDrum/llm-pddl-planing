(define (domain sokoban)
(:requirements :typing)
(:types type1 type2 type3)
(:predicates 
             (predicate3-robot ?var3 - type1)
             (predicate3 ?var5 - type3 ?var3 - type1)
             (predicate2 ?var7 - type1 ?var8 - type1 ?var11 - type2) 
             (predicate1 ?var3 - type1)
)

(:action action1
	:parameters (?var10 - type1 ?var1 - type1 ?var12 - type2)
	:precondition (and (predicate1 ?var1) (predicate3-robot ?var10) (predicate2 ?var10 ?var1 ?var12))
	:effect (and (predicate3-robot ?var1) (not (predicate3-robot ?var10))))
             
(:action action2
	:parameters  (?var9 - type1 ?var4 - type1 ?var2 - type1 ?var12 - type2 ?var6 - type3)
	:precondition (and (predicate3-robot ?var9) (predicate3 ?var6 ?var4) (predicate1 ?var2)
	           (predicate2 ?var9 ?var4 ?var12) (predicate2 ?var4 ?var2 ?var12))

	:effect (and (predicate3-robot ?var4) (predicate3 ?var6 ?var2) (predicate1 ?var4)
             (not (predicate3-robot ?var9)) (not (predicate3 ?var6 ?var4)) (not (predicate1 ?var2))))
)