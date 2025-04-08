(define (domain miconic)
  (:requirements :strips)
  
(:predicates 
  (predicate3 ?person ?predicate4)
  (predicate4 ?predicate4)
  (predicate7 ?predicate7)
  (predicate9 ?person ?predicate4)
  (predicate5 ?floor1 ?floor2)
  (predicate2 ?person)
  (predicate1 ?person)
  (predicate6-at ?predicate4)
)

(:action action1
  :parameters (?f ?p)
  :precondition (and (predicate4 ?f) (predicate7 ?p)(predicate6-at ?f) (predicate3 ?p ?f))
  :effect (predicate2 ?p))

(:action action2
  :parameters (?f  ?p)
  :precondition (and (predicate4 ?f) (predicate7 ?p) (predicate6-at ?f) (predicate9 ?p ?f)
		     (predicate2 ?p))
  :effect (and (not (predicate2 ?p))
	       (predicate1 ?p)))

(:action action3
  :parameters (?f1 ?f2)
  :precondition (and (predicate4 ?f1) (predicate4 ?f2) (predicate6-at ?f1) (predicate5 ?f1 ?f2))
  :effect (and (predicate6-at ?f2) (not (predicate6-at ?f1))))

(:action action4
  :parameters (?f1 ?f2)
  :precondition (and (predicate4 ?f1) (predicate4 ?f2) (predicate6-at ?f1) (predicate5 ?f2 ?f1))
  :effect (and (predicate6-at ?f2) (not (predicate6-at ?f1))))
)