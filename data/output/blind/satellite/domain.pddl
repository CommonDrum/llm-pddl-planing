(define (domain predicate9)
(:requirements :equality :strips)
(:predicates
	 (predicate8 ?var4 ?var2) (predicate10 ?var4 ?var7) (predicate7 ?var2 ?var6) (predicate4 ?var2) (predicate3 ?var4) (predicate12 ?var4) (predicate1 ?var6 ?var7) (predicate5 ?var4 ?var6)(predicate9 ?var5) (predicate11 ?var5) (predicate2 ?var5) (predicate6 ?var5) )
(:action action1
 :parameters ( ?var2 ?var1 ?var3)
 :precondition
	(and (predicate9 ?var2) (predicate11 ?var1) (predicate11 ?var3)  (predicate7 ?var2 ?var3))
 :effect
	(and (predicate7 ?var2 ?var1) (not (predicate7 ?var2 ?var3))))

(:action action2
 :parameters ( ?var4 ?var2)
 :precondition
	(and (predicate2 ?var4) (predicate9 ?var2)  (predicate8 ?var4 ?var2) (predicate4 ?var2))
 :effect
	(and (predicate3 ?var4) (not (predicate12 ?var4)) (not (predicate4 ?var2))))

(:action action3
 :parameters ( ?var4 ?var2)
 :precondition
	(and (predicate2 ?var4) (predicate9 ?var2)  (predicate8 ?var4 ?var2) (predicate3 ?var4))
 :effect
	(and (predicate4 ?var2) (not (predicate3 ?var4))))

(:action action4
 :parameters ( ?var2 ?var4 ?var6)
 :precondition
	(and (predicate9 ?var2) (predicate2 ?var4) (predicate11 ?var6)  (predicate8 ?var4 ?var2) (predicate5 ?var4 ?var6) (predicate7 ?var2 ?var6) (predicate3 ?var4))
 :effect
	 (predicate12 ?var4))

(:action action5
 :parameters ( ?var2 ?var6 ?var4 ?var7)
 :precondition
	(and (predicate9 ?var2) (predicate11 ?var6) (predicate2 ?var4) (predicate6 ?var7)  (predicate12 ?var4) (predicate8 ?var4 ?var2) (predicate10 ?var4 ?var7) (predicate3 ?var4) (predicate7 ?var2 ?var6) (predicate3 ?var4))
 :effect
	 (predicate1 ?var6 ?var7))
)