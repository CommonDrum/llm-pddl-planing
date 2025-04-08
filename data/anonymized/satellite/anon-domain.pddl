(define (domain predicate3)
(:requirements :equality :strips)
(:predicates
	 (predicate2 ?i ?s) (predicate7 ?i ?m) (predicate6 ?s ?d) (predicate11 ?s) (predicate13 ?i) (predicate4 ?i) (predicate9 ?d ?m) (predicate12 ?i ?d)(predicate3 ?x) (predicate14 ?x) (predicate15 ?x) (predicate5 ?x) )
(:action action1
 :parameters ( ?s ?d_new ?d_prev)
 :precondition
	(and (predicate3 ?s) (predicate14 ?d_new) (predicate14 ?d_prev)  (predicate6 ?s ?d_prev))
 :effect
	(and (predicate6 ?s ?d_new) (not (predicate6 ?s ?d_prev))))

(:action action2
 :parameters ( ?i ?s)
 :precondition
	(and (predicate15 ?i) (predicate3 ?s)  (predicate2 ?i ?s) (predicate11 ?s))
 :effect
	(and (predicate13 ?i) (not (predicate4 ?i)) (not (predicate11 ?s))))

(:action action3
 :parameters ( ?i ?s)
 :precondition
	(and (predicate15 ?i) (predicate3 ?s)  (predicate2 ?i ?s) (predicate13 ?i))
 :effect
	(and (predicate11 ?s) (not (predicate13 ?i))))

(:action action4
 :parameters ( ?s ?i ?d)
 :precondition
	(and (predicate3 ?s) (predicate15 ?i) (predicate14 ?d)  (predicate2 ?i ?s) (predicate12 ?i ?d) (predicate6 ?s ?d) (predicate13 ?i))
 :effect
	 (predicate4 ?i))

(:action action5
 :parameters ( ?s ?d ?i ?m)
 :precondition
	(and (predicate3 ?s) (predicate14 ?d) (predicate15 ?i) (predicate5 ?m)  (predicate4 ?i) (predicate2 ?i ?s) (predicate7 ?i ?m) (predicate13 ?i) (predicate6 ?s ?d) (predicate13 ?i))
 :effect
	 (predicate9 ?d ?m))
)