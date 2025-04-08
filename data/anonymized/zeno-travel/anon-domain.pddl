(define (domain zenotravel)
(:requirements :strips)
(:predicates
	(predicate4 ?x ?c)
	(predicate6 ?p ?a)
	(predicate3 ?l1 ?l2)
	(predicate2 ?p)
	(predicate1 ?x)
	(predicate8 ?x)
	(predicate5 ?x)
	(predicate7 ?a ?l)
)
(:action action1
 :parameters (?p ?a ?c)
 :precondition
	(and (predicate1 ?p) (predicate2 ?a) (predicate8 ?c)  (predicate4 ?p ?c) (predicate4 ?a ?c))
 :effect
	(and (predicate6 ?p ?a) (not (predicate4 ?p ?c))))

(:action action2
 :parameters ( ?p ?a ?c)
 :precondition
	(and (predicate1 ?p) (predicate2 ?a) (predicate8 ?c)  (predicate6 ?p ?a) (predicate4 ?a ?c))
 :effect
	(and (predicate4 ?p ?c) (not (predicate6 ?p ?a))))

(:action action3
 :parameters ( ?a ?c1 ?c2 ?l1 ?l2)
 :precondition
	(and (predicate2 ?a) (predicate8 ?c1) (predicate8 ?c2) (predicate5 ?l1) (predicate5 ?l2)  (predicate4 ?a ?c1) (predicate7 ?a ?l1) (predicate3 ?l2 ?l1))
 :effect
	(and (predicate4 ?a ?c2) (predicate7 ?a ?l2) (not (predicate4 ?a ?c1)) (not (predicate7 ?a ?l1))))

(:action action4
 :parameters ( ?a ?c1 ?c2 ?l1 ?l2 ?l3)
 :precondition
	(and (predicate2 ?a) (predicate8 ?c1) (predicate8 ?c2) (predicate5 ?l1) (predicate5 ?l2) (predicate5 ?l3)  (predicate4 ?a ?c1) (predicate7 ?a ?l1) (predicate3 ?l2 ?l1) (predicate3 ?l3 ?l2))
 :effect
	(and (predicate4 ?a ?c2) (predicate7 ?a ?l3) (not (predicate4 ?a ?c1)) (not (predicate7 ?a ?l1))))

(:action action5
 :parameters ( ?a ?c ?l ?l1)
 :precondition
	(and (predicate2var10) (predicate8 ?c) (predicate5 ?l) (predicate5 ?l1)  (predicate7 ?a ?l) (predicate3 ?l ?l1) (predicate4 ?a ?c))
 :effect
	(and (predicate7 ?a ?l1) (not (predicate7 ?a ?l))))
)