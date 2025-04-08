(define (domain sokoban)
(:requirements :typing)
(:types type1 type2 type3)
(:predicates 
             (predicate1 ?l - type1)
             (predicate4 ?o - type3 ?l - type1)
             (predicate3 ?l1 - type1 ?l2 - type1 ?d - type2) 
             (predicate2 ?l - type1)
)

(:action action1
	:parameters (?from - type1 ?to - type1 ?type2 - type2)
	:precondition (and (predicate2 ?to) (predicate1 ?from) (predicate3 ?from ?to ?type2))
	:effect (and (predicate1 ?to) (not (predicate1 ?from))))
             
(:action action2
	:parameters  (?rloc - type1 ?bloc - type1 ?floc - type1 ?type2 - type2 ?b - type3)
	:precondition (and (predicate1 ?rloc) (predicate4 ?b ?bloc) (predicate2 ?floc)
	           (predicate3 ?rloc ?bloc ?type2) (predicate3 ?bloc ?floc ?type2))

	:effect (and (predicate1 ?bloc) (predicate4 ?b ?floc) (predicate2 ?bloc)
             (not (predicate1 ?rloc)) (not (predicate4 ?b ?bloc)) (not (predicate2 ?floc))))
)