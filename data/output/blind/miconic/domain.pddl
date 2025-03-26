(define (domain miconic)
  (:requirements :strips)
  
(:predicates 
  (predicate8 ?var7 ?predicate2)
  (predicate2 ?predicate2)
  (predicate6 ?predicate6)
  (predicate3 ?var7 ?predicate2)
  (predicate5 ?var9 ?var4)
  (predicate7 ?var7)
  (predicate4 ?var7)
  (predicate1-at ?predicate2)
)

(:action action1
  :parameters (?var5 ?var3)
  :precondition (and (predicate2 ?var5) (predicate6 ?var3)(predicate1-at ?var5) (predicate8 ?var3 ?var5))
  :effect (predicate7 ?var3))

(:action action2
  :parameters (?var5  ?var3)
  :precondition (and (predicate2 ?var5) (predicate6 ?var3) (predicate1-at ?var5) (predicate3 ?var3 ?var5)
		     (predicate7 ?var3))
  :effect (and (not (predicate7 ?var3))
	       (predicate4 ?var3)))

(:action action3
  :parameters (?var6 ?var2)
  :precondition (and (predicate2 ?var6) (predicate2 ?var2) (predicate1-at ?var6) (predicate5 ?var6 ?var2))
  :effect (and (predicate1-at ?var2) (not (predicate1-at ?var6))))

(:action action4
  :parameters (?var6 ?var2)
  :precondition (and (predicate2 ?var6) (predicate2 ?var2) (predicate1-at ?var6) (predicate5 ?var2 ?var6))
  :effect (and (predicate1-at ?var2) (not (predicate1-at ?var6))))
)