(define (domain ferry)
   (:predicates (predicate6-eq ?var6 ?var2)
		(predicate3 ?var4)
		(predicate1 ?var3)
		(predicate4-ferry ?var3)
		(predicate4 ?var4 ?var3)
		(predicate5-ferry)
		(predicate2 ?var4))

   (:action action1
       :parameters  (?var7 ?var1)
       :precondition (and (predicate6-eq ?var7 ?var1) 
                          (predicate1 ?var7) (predicate1 ?var1) (predicate4-ferry ?var7))
       :effect (and  (predicate4-ferry ?var1)
		     (predicate6 (predicate4-ferry ?var7))))


   (:action action2
       :parameters (?predicate3 ?var8)
       :precondition  (and  (predicate3 ?predicate3) (predicate1 ?var8)
			    (predicate4 ?predicate3 ?var8) (predicate4-ferry ?var8) (predicate5-ferry))
       :effect (and (predicate2 ?predicate3)
		    (predicate6 (predicate4 ?predicate3 ?var8)) 
		    (predicate6 (predicate5-ferry))))

   (:action action3
       :parameters  (?predicate3  ?var8)
       :precondition  (and  (predicate3 ?predicate3) (predicate1 ?var8)
			    (predicate2 ?predicate3) (predicate4-ferry ?var8))
       :effect (and (predicate4 ?predicate3 ?var8)
		    (predicate5-ferry)
		    (predicate6 (predicate2 ?predicate3)))))