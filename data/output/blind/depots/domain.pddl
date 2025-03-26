(define (domain depots)
(:requirements :strips :typing)
(:types type1 type2 - type4
	type5 type6 - type1
        type9 type10 type11 - type2
        type14 type15 - type11)

(:predicates (predicate5 ?var3 - type2 ?var4 - type1)
             (predicate2 ?var3 - type15 ?var4 - type11)
             (predicate6 ?var3 - type15 ?var4 - type9)
             (predicate3 ?var3 - type10 ?var4 - type15)
             (predicate4 ?var3 - type10)
             (predicate1 ?var3 - type11))
	
(:action action1
  :parameters (?var3 - type9 ?var4 - type1 ?var1 - type1) 
  :precondition (and (predicate5 ?var3 ?var4))
  :effect (and (not (predicate5 ?var3 ?var4)) (predicate5 ?var3 ?var1)))

(:action action2
  :parameters (?var3 - type10 ?var4 - type15 ?var1 - type11 ?var2 - type1)
  :precondition (and (predicate5 ?var3 ?var2) (predicate4 ?var3) (predicate5 ?var4 ?var2) (predicate2 ?var4 ?var1) (predicate1 ?var4))
  :effect (and (not (predicate5 ?var4 ?var2)) (predicate3 ?var3 ?var4) (not (predicate1 ?var4)) (not (predicate4 ?var3)) (predicate1 ?var1) (not (predicate2 ?var4 ?var1))))

(:action action3 
  :parameters (?var3 - type10 ?var4 - type15 ?var1 - type11 ?var2 - type1)
  :precondition (and (predicate5 ?var3 ?var2) (predicate5 ?var1 ?var2) (predicate1 ?var1) (predicate3 ?var3 ?var4))
  :effect (and (predicate4 ?var3) (not (predicate3 ?var3 ?var4)) (predicate5 ?var4 ?var2) (not (predicate1 ?var1)) (predicate1 ?var4)(predicate2 ?var4 ?var1)))

(:action action4
  :parameters (?var3 - type10 ?var4 - type15 ?var1 - type9 ?var2 - type1)
  :precondition (and (predicate5 ?var3 ?var2) (predicate5 ?var1 ?var2) (predicate3 ?var3 ?var4))
  :effect (and (not (predicate3 ?var3 ?var4)) (predicate6 ?var4 ?var1) (predicate4 ?var3)))

(:action action5 
  :parameters (?var3 - type10 ?var4 - type15 ?var1 - type9 ?var2 - type1)
  :precondition (and (predicate5 ?var3 ?var2) (predicate5 ?var1 ?var2) (predicate4 ?var3) (predicate6 ?var4 ?var1))
  :effect (and (not (predicate6 ?var4 ?var1)) (not (predicate4 ?var3)) (predicate3 ?var3 ?var4)))
)
