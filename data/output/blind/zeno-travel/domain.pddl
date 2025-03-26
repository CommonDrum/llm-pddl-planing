(define (domain zenotravel)
(:requirements :strips)
(:predicates
	(predicate4 ?var6 ?var2)
	(predicate7 ?var3 ?var5)
	(predicate5 ?var7 ?var8)
	(predicate8 ?var3)
	(predicate6 ?var6)
	(predicate2 ?var6)
	(predicate3 ?var6)
	(predicate1 ?var5 ?var1)
)
(:action action1
 :parameters (?var3 ?var5 ?var2)
 :precondition
	(and (predicate6 ?var3) (predicate8 ?var5) (predicate2 ?var2)  (predicate4 ?var3 ?var2) (predicate4 ?var5 ?var2))
 :effect
	(and (predicate7 ?var3 ?var5) (not (predicate4 ?var3 ?var2))))

(:action action2
 :parameters ( ?var3 ?var5 ?var2)
 :precondition
	(and (predicate6 ?var3) (predicate8 ?var5) (predicate2 ?var2)  (predicate7 ?var3 ?var5) (predicate4 ?var5 ?var2))
 :effect
	(and (predicate4 ?var3 ?var2) (not (predicate7 ?var3 ?var5))))

(:action action3
 :parameters ( ?var5 ?var9 ?var10 ?var7 ?var8)
 :precondition
	(and (predicate8 ?var5) (predicate2 ?var9) (predicate2 ?var10) (predicate3 ?var7) (predicate3 ?var8)  (predicate4 ?var5 ?var9) (predicate1 ?var5 ?var7) (predicate5 ?var8 ?var7))
 :effect
	(and (predicate4 ?var5 ?var10) (predicate1 ?var5 ?var8) (not (predicate4 ?var5 ?var9)) (not (predicate1 ?var5 ?var7))))

(:action action4
 :parameters ( ?var5 ?var9 ?var10 ?var7 ?var8 ?var4)
 :precondition
	(and (predicate8 ?var5) (predicate2 ?var9) (predicate2 ?var10) (predicate3 ?var7) (predicate3 ?var8) (predicate3 ?var4)  (predicate4 ?var5 ?var9) (predicate1 ?var5 ?var7) (predicate5 ?var8 ?var7) (predicate5 ?var4 ?var8))
 :effect
	(and (predicate4 ?var5 ?var10) (predicate1 ?var5 ?var4) (not (predicate4 ?var5 ?var9)) (not (predicate1 ?var5 ?var7))))

(:action action5
 :parameters ( ?var5 ?var2 ?var1 ?var7)
 :precondition
	(and (predicate8?var5) (predicate2 ?var2) (predicate3 ?var1) (predicate3 ?var7)  (predicate1 ?var5 ?var1) (predicate5 ?var1 ?var7) (predicate4 ?var5 ?var2))
 :effect
	(and (predicate1 ?var5 ?var7) (not (predicate1 ?var5 ?var1))))
)