(define (domain ferry)
   (:predicates (predicate4 ?x ?y)
		(predicate2 ?c)
		(predicate1 ?l)
		(predicate6-ferry ?l)
		(predicate6 ?c ?l)
		(predicate3)
		(predicate9 ?c))

   (:action action1
       :parameters  (?from ?to)
       :precondition (and (predicate4 ?from ?to) 
                          (predicate1 ?from) (predicate1 ?to) (predicate6-ferry ?from))
       :effect (and  (predicate6-ferry ?to)
		     (predicate5 (predicate6-ferry ?from))))


   (:action action2
       :parameters (?predicate2 ?loc)
       :precondition  (and  (predicate2 ?predicate2) (predicate1 ?loc)
			    (predicate6 ?predicate2 ?loc) (predicate6-ferry ?loc) (predicate3))
       :effect (and (predicate9 ?predicate2)
		    (predicate5 (predicate6 ?predicate2 ?loc)) 
		    (predicate5 (predicate3))))

   (:action action3
       :parameters  (?predicate2  ?loc)
       :precondition  (and  (predicate2 ?predicate2) (predicate1 ?loc)
			    (predicate9 ?predicate2) (predicate6-ferry ?loc))
       :effect (and (predicate6 ?predicate2 ?loc)
		    (predicate3)
		    (predicate5 (predicate9 ?predicate2)))))