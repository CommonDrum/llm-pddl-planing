(define (domain predicate14)
(:requirements :strips)
(:predicates
	 (predicate15 ?var11 ?var2) (predicate3 ?var11 ?var2) (predicate32 ?var4 ?var11 ?var2) (predicate5 ?var4) (predicate27 ?var4) (predicate17 ?var4) (predicate18 ?var1) (predicate10 ?var4 ?var6) (predicate12 ?var4 ?var6) (predicate31 ?var1) (predicate24 ?var5 ?var4) (predicate8 ?var5 ?var13) (predicate22 ?var4) (predicate25 ?var6 ?var8) (predicate2 ?var4 ?var7 ?var13) (predicate7 ?var6) (predicate21 ?var6) (predicate29 ?var7 ?var13) (predicate23 ?var6) (predicate16 ?var6) (predicate28 ?var7 ?var6) (predicate4 ?var1 ?var4) (predicate13 ?var9 ?var7) (predicate6 ?var9 ?var4) (predicate9 ?var3)(predicate14 ?var11) (predicate30 ?var11) (predicate1 ?var11) (predicate11 ?var11) (predicate19 ?var11) (predicate26 ?var11) (predicate20 ?var11) )
(:action action1
 :parameters ( ?var11 ?var2 ?var10)
 :precondition
	(and (predicate14 ?var11) (predicate30 ?var2) (predicate30 ?var10)  (predicate32 ?var11 ?var2 ?var10) (predicate22 ?var11) (predicate15 ?var11 ?var2) (predicate25 ?var2 ?var10))
 :effect
	(and (predicate15 ?var11 ?var10) (not (predicate15 ?var11 ?var2))))

(:action action2
 :parameters ( ?var11 ?var1 ?var8)
 :precondition
	(and (predicate14 ?var11) (predicate1 ?var1) (predicate30 ?var8)  (predicate15 ?var11 ?var8) (predicate23 ?var8) (predicate5 ?var11) (predicate4 ?var1 ?var11) (predicate18 ?var1))
 :effect
	(and (predicate31 ?var1) (predicate12 ?var11 ?var8) (not (predicate18 ?var1)) (not (predicate23 ?var8))))

(:action action3
 :parameters ( ?var11 ?var1 ?var8)
 :precondition
	(and (predicate14 ?var11) (predicate1 ?var1) (predicate30 ?var8) (predicate15 ?var11 ?var8) (predicate16 ?var8) (predicate27 ?var11) (predicate4 ?var1 ?var11) (predicate18 ?var1))
 :effect
	(and (predicate31 ?var1) (predicate10 ?var11 ?var8) (not (predicate18 ?var1)) (not (predicate16 ?var8))))

(:action action4
 :parameters ( ?var11 ?var2)
 :precondition
	(and (predicate14 ?var11) (predicate1 ?var2)  (predicate4 ?var2 ?var11) (predicate31 ?var2))
 :effect
	(and (predicate18 ?var2) (not (predicate31 ?var2))))

(:action action5
 :parameters ( ?var4 ?var9 ?var12 ?var6)
 :precondition
	(and (predicate14 ?var4) (predicate11 ?var9) (predicate20 ?var12) (predicate30 ?var6)  (predicate17 ?var4) (predicate13 ?var9 ?var12) (predicate15 ?var4 ?var6) (predicate28 ?var12 ?var6) (predicate6 ?var9 ?var4))
 :effect
	 (predicate24 ?var9 ?var4))

(:action action6
 :parameters ( ?var4 ?var8 ?var7 ?var9 ?var13)
 :precondition
	(and (predicate14 ?var4) (predicate30 ?var8) (predicate20 ?var7) (predicate11 ?var9) (predicate19 ?var13)  (predicate24 ?var9 ?var4) (predicate6 ?var9 ?var4) (predicate17 ?var4) (predicate8 ?var9 ?var13) (predicate28 ?var7 ?var8) (predicate15 ?var4 ?var8))
 :effect
	(and (predicate2 ?var4 ?var7 ?var13) (not (predicate24 ?var9 ?var4))))

(:action action7
 :parameters ( ?var4 ?var3 ?var8 ?var11 ?var2)
 :precondition
	(and (predicate14 ?var4) (predicate26 ?var3) (predicate30 ?var8) (predicate30 ?var11) (predicate30 ?var2)  (predicate15 ?var4 ?var11) (predicate3 ?var3 ?var2) (predicate12 ?var4 ?var8) (predicate25 ?var11 ?var2) (predicate22 ?var4) (predicate9 ?var3))
 :effect
	(and (predicate9 ?var3) (predicate7 ?var8) (predicate22 ?var4) (not (predicate22 ?var4)) (not (predicate9 ?var3))))

(:action action8
 :parameters ( ?var4 ?var3 ?var8 ?var11 ?var2)
 :precondition
	(and (predicate14 ?var4) (predicate26 ?var3) (predicate30 ?var8) (predicate30 ?var11) (predicate30 ?var2)  (predicate15 ?var4 ?var11) (predicate3 ?var3 ?var2) (predicate10 ?var4 ?var8) (predicate25 ?var11 ?var2) (predicate22 ?var4) (predicate9 ?var3))
 :effect
	(and (predicate9 ?var3) (predicate21 ?var8) (predicate22 ?var4) (not (predicate22 ?var4)) (not (predicate9 ?var3))))

(:action action9
 :parameters ( ?var4 ?var3 ?var7 ?var13 ?var11 ?var2)
 :precondition
	(and (predicate14 ?var4) (predicate26 ?var3) (predicate20 ?var7) (predicate19 ?var13) (predicate30 ?var11) (predicate30 ?var2)  (predicate15 ?var4 ?var11) (predicate3 ?var3 ?var2) (predicate2 ?var4 ?var7 ?var13) (predicate25 ?var11 ?var2) (predicate22 ?var4) (predicate9 ?var3))
 :effect
	(and (predicate9 ?var3) (predicate29 ?var7 ?var13) (predicate22 ?var4) (not (predicate22 ?var4)) (not (predicate9 ?var3))))
)