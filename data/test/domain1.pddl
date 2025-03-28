;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; 4 Op- blocks world
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (domain BLOCKS)
  (:requirements :strips :typing :equality)
  (:types type1)
  (:predicates (predicate2 ?var1 ?var2 - type1)
	       (predicate3 ?var1 - type1)
	       (predicate1 ?var1 - type1)
	       (predicate4)
	       (predicate5 ?var1 - type1)
	       )

  (:action action1
	     :parameters (?var1 - type1)
	     :precondition (and (predicate1 ?var1) (predicate3 ?var1) (predicate4))
	     :effect
	     (and (not (predicate3 ?var1))
		   (not (predicate1 ?var1))
		   (not (predicate4))
		   (predicate5 ?var1)))

  (:action action2
	     :parameters (?var1 - type1)
	     :precondition (predicate5 ?var1)
	     :effect
	     (and (not (predicate5 ?var1))
		   (predicate1 ?var1)
		   (predicate4)
		   (predicate3 ?var1)))
		   
  (:action action3
	     :parameters (?var1 ?var2 - type1)
	     :precondition (and (predicate5 ?var1) (predicate1 ?var2) (not (= ?var1 ?var2)))
	     :effect
	     (and (not (predicate5 ?var1))
		   (not (predicate1 ?var2))
		   (predicate1 ?var1)
		   (predicate4)
		   (predicate2 ?var1 ?var2)))

  (:action action4
	     :parameters (?var1 ?var2 - type1)
	     :precondition (and (predicate2 ?var1 ?var2) (predicate1 ?var1) (predicate4) (not (= ?var1 ?var2)))
	     :effect
	     (and (predicate5 ?var1)
		   (predicate1 ?var2)
		   (not (predicate1 ?var1))
		   (not (predicate4))
		   (not (predicate2 ?var1 ?var2)))))
