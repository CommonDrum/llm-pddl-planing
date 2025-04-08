```pddl
(define (domain miconic)
  (:requirements :strips :typing)
  (:types passenger floor)
  (:predicates 
    (predicate3 ?p - passenger ?f - floor)
    (predicate4 ?f - floor)
    (predicate5 ?f1 - floor ?f2 - floor)
    (predicate6-at ?f - floor)
    (predicate7 ?p - passenger)
    (predicate9 ?p - passenger ?f - floor)
  )
  (:action action1
    :parameters (?f - floor ?p - passenger)
    :precondition (and (predicate6-at ?f) (predicate7 ?p) (predicate3 ?p ?f))
    :effect (and (not (predicate6-at ?f)) (predicate9 ?p ?f))
  (:action action2
    :parameters (?f - floor ?p - passenger)
    :precondition (and (predicate6-at ?f) (predicate7 ?p) (predicate9 ?p ?f))
    :effect (and (not (predicate9 ?p ?f)) (predicate3 ?p ?f)))
  (:action action3
    :parameters (?from - floor ?to - floor)
    :precondition (and (predicate6-at ?from) (predicate5 ?from ?to))
    :effect (and (not (predicate6-at ?from)) (predicate6-at ?to)))
  (:action action4
    :parameters (?from - floor ?to - floor)
    :precondition (and (predicate6-at ?from) (predicate5 ?to ?from))
    :effect (and (not (predicate6-at ?from)) (predicate6-at ?to)))
)
```