(define (domain predicate36)
(:requirements :strips)
(:predicates
	 (predicate19 ?x ?y) (predicate24 ?x ?y) (predicate5 ?r ?x ?y) (predicate35 ?r) (predicate37 ?r) (predicate4 ?r) (predicate28 ?s) (predicate32 ?r ?w) (predicate15 ?r ?w) (predicate21 ?s) (predicate14 ?c ?r) (predicate25 ?c ?m) (predicate12 ?r) (predicate30 ?w ?p) (predicate6 ?r ?o ?m) (predicate20 ?w) (predicate23 ?w) (predicate16 ?o ?m) (predicate13 ?w) (predicate34 ?w) (predicate31 ?o ?w) (predicate2 ?s ?r) (predicate27 ?i ?o) (predicate1 ?i ?r) (predicate33 ?l)(predicate36 ?x) (predicate26 ?x) (predicate11 ?x) (predicate9 ?x) (predicate3 ?x) (predicate29 ?x) (predicate17 ?x) )
(:action action1
 :parameters ( ?x ?y ?z)
 :precondition
	(and (predicate36 ?x) (predicate26 ?y) (predicate26 ?z)  (predicate5 ?x ?y ?z) (predicate12 ?x) (predicate19 ?x ?y) (predicate30 ?y ?z))
 :effect
	(and (predicate19 ?x ?z) (not (predicate19 ?x ?y))))

(:action action2
 :parameters ( ?x ?s ?p)
 :precondition
	(and (predicate36 ?x) (predicate11 ?s) (predicate26 ?p)  (predicate19 ?x ?p) (predicate13 ?p) (predicate35 ?x) (predicate2 ?s ?x) (predicate28 ?s))
 :effect
	(and (predicate21 ?s) (predicate15 ?x ?p) (not (predicate28 ?s)) (not (predicate13 ?p))))

(:action action3
 :parameters ( ?x ?s ?p)
 :precondition
	(and (predicate36 ?x) (predicate11 ?s) (predicate26 ?p) (predicate19 ?x ?p) (predicate34 ?p) (predicate37 ?x) (predicate2 ?s ?x) (predicate28 ?s))
 :effect
	(and (predicate21 ?s) (predicate32 ?x ?p) (not (predicate28 ?s)) (not (predicate34 ?p))))

(:action action4
 :parameters ( ?x ?y)
 :precondition
	(and (predicate36 ?x) (predicate11 ?y)  (predicate2 ?y ?x) (predicate21 ?y))
 :effect
	(and (predicate28 ?y) (not (predicate21 ?y))))

(:action action5
 :parameters ( ?r ?i ?t ?w)
 :precondition
	(and (predicate36 ?r) (predicate9 ?i) (predicate17 ?t) (predicate26 ?w)  (predicate4 ?r) (predicate27 ?i ?t) (predicate19 ?r ?w) (predicate31 ?t ?w) (predicate1 ?i ?r))
 :effect
	 (predicate14 ?i ?r))

(:action action6
 :parameters ( ?r ?p ?o ?i ?m)
 :precondition
	(and (predicate36 ?r) (predicate26 ?p) (predicate17 ?o) (predicate9 ?i) (predicate3 ?m)  (predicate14 ?i ?r) (predicate1 ?i ?r) (predicate4 ?r) (predicate25 ?i ?m) (predicate31 ?o ?p) (predicate19 ?r ?p))
 :effect
	(and (predicate6 ?r ?o ?m) (not (predicate14 ?i ?r))))

(:action action7
 :parameters ( ?r ?l ?p ?x ?y)
 :precondition
	(and (predicate36 ?r) (predicate29 ?l) (predicate26 ?p) (predicate26 ?x) (predicate26 ?y)  (predicate19 ?r ?x) (predicate24 ?l ?y) (predicate15 ?r ?p) (predicate30 ?x ?y) (predicate12 ?r) (predicate33 ?l))
 :effect
	(and (predicate33 ?l) (predicate20 ?p) (predicate12 ?r) (not (predicate12 ?r)) (not (predicate33 ?l))))

(:action action8
 :parameters ( ?r ?l ?p ?x ?y)
 :precondition
	(and (predicate36 ?r) (predicate29 ?l) (predicate26 ?p) (predicate26 ?x) (predicate26 ?y)  (predicate19 ?r ?x) (predicate24 ?l ?y) (predicate32 ?r ?p) (predicate30 ?x ?y) (predicate12 ?r) (predicate33 ?l))
 :effect
	(and (predicate33 ?l) (predicate23 ?p) (predicate12 ?r) (not (predicate12 ?r)) (not (predicate33 ?l))))

(:action action9
 :parameters ( ?r ?l ?o ?m ?x ?y)
 :precondition
	(and (predicate36 ?r) (predicate29 ?l) (predicate17 ?o) (predicate3 ?m) (predicate26 ?x) (predicate26 ?y)  (predicate19 ?r ?x) (predicate24 ?l ?y) (predicate6 ?r ?o ?m) (predicate30 ?x ?y) (predicate12 ?r) (predicate33 ?l))
 :effect
	(and (predicate33 ?l) (predicate16 ?o ?m) (predicate12 ?r) (not (predicate12 ?r)) (not (predicate33 ?l))))
)