```pddl
(define (domain miconic)
  (:requirements :strips :typing)
  (:types
    passenger - object
    floor - object
  )
  (:predicates
    (predicate1 ?p - passenger ?f - floor)
    (predicate2 ?f - floor)
    (predicate3 ?p - passenger)
    (predicate4 ?p - passenger ?f - floor)
    (predicate5 ?f1 - floor ?f2 - floor)
    (predicate8 ?f - floor)
  )
  (:action action1
    :parameters (?f - floor ?p - passenger)
    :precondition (and (predicate3 ?p) (predicate2 ?f))
    :effect (and (predicate1 ?p ?f))
  )
  (:action action2
    :parameters (?f - floor ?p - passenger)
    :precondition (and (predicate1 ?p ?f) (predicate4 ?p ?f))
    :effect (and (not (predicate1 ?p ?f)))
  )
  (:action action3
    :parameters (?from - floor ?to - floor)
    :precondition (and (predicate5 ?from ?to))
    :effect (and (predicate8 ?to) (not (predicate8 ?from))))
  )
  (:action action4
    :parameters (?from - floor ?to - floor)
    :precondition (and (predicate5 ?from ?to))
    :effect (and (predicate8 ?to) (not (predicate8 ?from))))
  )
)
```