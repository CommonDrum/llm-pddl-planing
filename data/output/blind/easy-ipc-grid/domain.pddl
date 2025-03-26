(define (domain grid)
(:requirements :strips :typing)
(:types type1 type2 type3)
(:predicates (predicate1 ?var8 ?var4 - type1)
             (type3-type2 ?var3 - type3 ?var2 - type2)
             (predicate6-type2 ?var8 - type1 ?var2 - type2)
             (predicate4 ?var6 - type3 ?var8 - type1 )
	     (predicate4-robot ?var8 - type1)
             (predicate5 ?var8 - type1)
             (predicate2 ?var3 - type3)
             (predicate7 ?var8 - type1)
)


(:action action1
:parameters (?var7 ?var1 - type1 ?type3 - type3 ?type2 - type2)
:precondition (and (predicate1 ?var7 ?var1) (type3-type2 ?type3 ?type2)
                   (predicate6-type2 ?var1 ?type2) (predicate4-robot ?var7) 
                   (predicate5 ?var1) (predicate2 ?type3))
:effect (and  (predicate7 ?var1) (not (predicate5 ?var1)))
)

(:action action2
:parameters (?var7 ?var10 - type1)
:precondition (and (predicate4-robot ?var7) (predicate1 ?var7 ?var10) (predicate7 ?var10))
:effect (and (predicate4-robot ?var10) (not (predicate4-robot ?var7)))
)

(:action action3
:parameters (?var7 - type1 ?type3 - type3)
:precondition (and (predicate4-robot ?var7) (predicate4 ?type3 ?var7))
:effect (and (predicate2 ?type3)
   (not (predicate4 ?type3 ?var7)))
)

)

	
