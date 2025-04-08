(define (domain depots)
(:requirements :strips :typing)
(:types type8 type13 - type4
	type5 type6 - type8
        type9 type10 type17 - type13
        type14 type15 - type17)

(:predicates (predicate9 ?x - type13 ?y - type8)
             (predicate13 ?x - type15 ?y - type17)
             (predicate11 ?x - type15 ?y - type9)
             (predicate6 ?x - type10 ?y - type15)
             (predicate1 ?x - type10)
             (predicate2 ?x - type17))
	
(:action action1
  :parameters (?x - type9 ?y - type8 ?z - type8) 
  :precondition (and (predicate9 ?x ?y))
  :effect (and (not (predicate9 ?x ?y)) (predicate9 ?x ?z)))

(:action action2
  :parameters (?x - type10 ?y - type15 ?z - type17 ?p - type8)
  :precondition (and (predicate9 ?x ?p) (predicate1 ?x) (predicate9 ?y ?p) (predicate13 ?y ?z) (predicate2 ?y))
  :effect (and (not (predicate9 ?y ?p)) (predicate6 ?x ?y) (not (predicate2 ?y)) (not (predicate1 ?x)) (predicate2 ?z) (not (predicate13 ?y ?z))))

(:action action3 
  :parameters (?x - type10 ?y - type15 ?z - type17 ?p - type8)
  :precondition (and (predicate9 ?x ?p) (predicate9 ?z ?p) (predicate2 ?z) (predicate6 ?x ?y))
  :effect (and (predicate1 ?x) (not (predicate6 ?x ?y)) (predicate9 ?y ?p) (not (predicate2 ?z)) (predicate2 ?y)(predicate13 ?y ?z)))

(:action action4
  :parameters (?x - type10 ?y - type15 ?z - type9 ?p - type8)
  :precondition (and (predicate9 ?x ?p) (predicate9 ?z ?p) (predicate6 ?x ?y))
  :effect (and (not (predicate6 ?x ?y)) (predicate11 ?y ?z) (predicate1 ?x)))

(:action action5 
  :parameters (?x - type10 ?y - type15 ?z - type9 ?p - type8)
  :precondition (and (predicate9 ?x ?p) (predicate9 ?z ?p) (predicate1 ?x) (predicate11 ?y ?z))
  :effect (and (not (predicate11 ?y ?z)) (not (predicate1 ?x)) (predicate6 ?x ?y)))
)
