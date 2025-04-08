(define (domain grid)
(:requirements :strips :typing)
(:types type1 type2 type3)
(:predicates (predicate5 ?x ?y - type1)
             (type3-type2 ?k - type3 ?s - type2)
             (predicate1-type2 ?x - type1 ?s - type2)
             (predicate8 ?r - type3 ?x - type1 )
	     (predicate2 ?x - type1)
             (predicate7 ?x - type1)
             (predicate10 ?k - type3)
             (predicate9 ?x - type1)
)


(:action action1
:parameters (?curpos ?lockpos - type1 ?type3 - type3 ?type2 - type2)
:precondition (and (predicate5 ?curpos ?lockpos) (type3-type2 ?type3 ?type2)
                   (predicate1-type2 ?lockpos ?type2) (predicate2 ?curpos) 
                   (predicate7 ?lockpos) (predicate10 ?type3))
:effect (and  (predicate9 ?lockpos) (not (predicate7 ?lockpos)))
)

(:action action2
:parameters (?curpos ?nextpos - type1)
:precondition (and (predicate2 ?curpos) (predicate5 ?curpos ?nextpos) (predicate9 ?nextpos))
:effect (and (predicate2 ?nextpos) (not (predicate2 ?curpos)))
)

(:action action3
:parameters (?curpos - type1 ?type3 - type3)
:precondition (and (predicate2 ?curpos) (predicate8 ?type3 ?curpos))
:effect (and (predicate10 ?type3)
   (not (predicate8 ?type3 ?curpos)))
)

)

	
