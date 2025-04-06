(define (domain sokoban)
(:requirements :typing)
(:types LOC DIR BOX)
(:predicates 
             (at-robot ?l - LOC)
             (at ?o - BOX ?l - LOC)
             (adjacent ?l1 - LOC ?l2 - LOC ?d - DIR) 
             (predicate2 ?l - LOC)
)

(:action move
	:parameters (?from - LOC ?to - LOC ?dir - DIR)
	:precondition (and (predicate2 ?to) (at-robot ?from) (adjacent ?from ?to ?dir))
	:effect (and (at-robot ?to) (not (at-robot ?from))))
             
(:action push
	:parameters  (?rloc - LOC ?bloc - LOC ?floc - LOC ?dir - DIR ?b - BOX)
	:precondition (and (at-robot ?rloc) (at ?b ?bloc) (predicate2 ?floc)
	           (adjacent ?rloc ?bloc ?dir) (adjacent ?bloc ?floc ?dir))

	:effect (and (at-robot ?bloc) (at ?b ?floc) (predicate2 ?bloc)
             (not (at-robot ?rloc)) (not (at ?b ?bloc)) (not (predicate2 ?floc))))
)