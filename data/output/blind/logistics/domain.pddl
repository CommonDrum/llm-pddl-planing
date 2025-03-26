;; logistics domain Typed version.

(define (domain logistics)
  (:requirements :strips :typing) 
  (:types type1 type2 type3 - type5
          type6 type7 - type3
          type10 type11 - type7
          type14 type15 - type2
  )
  (:predicates 
	(intype4type1 ?var7 - type2 ?type1 - type1) 
	(predicate2 ?var5 - type3 ?var7 - type2) 
	(predicate1 ?var1 - type6 ?var6 - type7)
  )
  (:action LOADtype4TRUCK
    :parameters (?var1 - type6 ?type10 - type10 ?var7 - type2)
    :precondition (and (predicate2 ?type10 ?var7) (predicate2 ?var1 ?var7))
    :effect (and (not (predicate2 ?var1 ?var7)) (predicate1 ?var1 ?type10))
  )
  (:action LOADtype4AIRPLANE
   :parameters (?var1 - type6 ?type11 - type11 ?var7 - type2)
   :precondition (and (predicate2 ?var1 ?var7) (predicate2 ?type11 ?var7))
   :effect (and (not (predicate2 ?var1 ?var7)) (predicate1 ?var1 ?type11))
  )
  (:action UNLOADtype4TRUCK
   :parameters (?var1 - type6 ?type10 - type10 ?var7 - type2)
   :precondition (and (predicate2 ?type10 ?var7) (predicate1 ?var1 ?type10))
   :effect (and (not (predicate1 ?var1 ?type10)) (predicate2 ?var1 ?var7))
  )
  (:action UNLOADtype4AIRPLANE
   :parameters (?var1 - type6 ?type11 - type11 ?var7 - type2)
   :precondition (and (predicate1 ?var1 ?type11) (predicate2 ?type11 ?var7))
   :effect (and (not (predicate1 ?var1 ?type11)) (predicate2 ?var1 ?var7))
  )
  (:action DRIVEtype4TRUCK
   :parameters (?type10 - type10 ?var9 - type2 ?var2 - type2 ?type1 - type1)
   :precondition (and (not (= ?var9 ?var2)) (predicate2 ?type10 ?var9) (intype4type1 ?var9 ?type1) (intype4type1 ?var2 ?type1))
   :effect (and (not (predicate2 ?type10 ?var9)) (predicate2 ?type10 ?var2))
  )
  (:action FLYtype4AIRPLANE
   :parameters (?type11 - type11 ?var9 - type14 ?var2 - type14)
   :precondition (and (not (= ?var9 ?var2)) (predicate2 ?type11 ?var9))
   :effect (and (not (predicate2 ?type11 ?var9)) (predicate2 ?type11 ?var2))
  )
)
