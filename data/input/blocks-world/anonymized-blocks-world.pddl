;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; 4 Op- blocks world
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(define (domain BLOCKS)
  (:requirements :strips :typing :equality)
  (:types type1)
  (:predicates (predicate1 ?var1 ?var2 - type1)
	       (ontable ?var1 - type1)
	       (predicate2 ?var1 - type1)
	       (handempty)
	       (holding ?var1 - type1)
	       )

  (:action action1
	     :parameters (?var1 - type1)
	     :precondition (and (predicate2 ?var1) (ontable ?var1) (handempty))
	     :effect
	     (and (not (ontable ?var1))
		   (not (predicate2 ?var1))
		   (not (handempty))
		   (holding ?var1)))

  (:action put-down
	     :parameters (?var1 - type1)
	     :precondition (holding ?var1)
	     :effect
	     (and (not (holding ?var1))
		   (predicate2 ?var1)
		   (handempty)
		   (ontable ?var1)))
  (:action action2
	     :parameters (?var1 ?var2 - type1)
	     :precondition (and (holding ?var1) (predicate2 ?var2) (not (= ?var1 ?var2)))
	     :effect
	     (and (not (holding ?var1))
		   (not (predicate2 ?var2))
		   (predicate2 ?var1)
		   (handempty)
		   (predicate1 ?var1 ?var2)))
  (:action unstack
	     :parameters (?var1 ?var2 - type1)
	     :precondition (and (predicate1 ?var1 ?var2) (predicate2 ?var1) (handempty) (not (= ?var1 ?var2)))
	     :effect
	     (and (holding ?var1)
		   (predicate2 ?var2)
		   (not (predicate2 ?var1))
		   (not (handempty))
		   (not (predicate1 ?var1 ?var2)))))
