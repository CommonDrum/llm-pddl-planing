;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; 4 Op- blocks world
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (domain BLOCKS)
  (:requirements :strips :typing :equality)
  (:types type1)
  (:predicates (predicate5 ?x ?y - type1)
	       (predicate4 ?x - type1)
	       (predicate1 ?x - type1)
	       (predicate2)
	       (predicate3 ?x - type1)
	       )

  (:action action1
	     :parameters (?x - type1)
	     :precondition (and (predicate1 ?x) (predicate4 ?x) (predicate2))
	     :effect
	     (and (not (predicate4 ?x))
		   (not (predicate1 ?x))
		   (not (predicate2))
		   (predicate3 ?x)))

  (:action action2
	     :parameters (?x - type1)
	     :precondition (predicate3 ?x)
	     :effect
	     (and (not (predicate3 ?x))
		   (predicate1 ?x)
		   (predicate2)
		   (predicate4 ?x)))
  (:action action3
	     :parameters (?x ?y - type1)
	     :precondition (and (predicate3 ?x) (predicate1 ?y) (not (= ?x ?y)))
	     :effect
	     (and (not (predicate3 ?x))
		   (not (predicate1 ?y))
		   (predicate1 ?x)
		   (predicate2)
		   (predicate5 ?x ?y)))
  (:action action4
	     :parameters (?x ?y - type1)
	     :precondition (and (predicate5 ?x ?y) (predicate1 ?x) (predicate2) (not (= ?x ?y)))
	     :effect
	     (and (predicate3 ?x)
		   (predicate1 ?y)
		   (not (predicate1 ?x))
		   (not (predicate2))
		   (not (predicate5 ?x ?y)))))
