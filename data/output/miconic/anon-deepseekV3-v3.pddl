```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    p - object
    f - object
  )
  (:predicates
    (predicate1 ?p - p ?f - f)
    (predicate2 ?f - f)
    (predicate3 ?p - p)
    (predicate4 ?p - p ?f - f)
    (predicate5 ?f1 - f ?f2 - f)
    (predicate8 ?f - f)
  )
  (:action action1
    :parameters (?f - f ?p - p)
    :precondition (and (predicate2 ?f) (predicate3 ?p))
    :effect (and (predicate1 ?p ?f))
  (:action action2
    :parameters (?f - f ?p - p)
    :precondition (and (predicate1 ?p ?f) (predicate2 ?f) (predicate3 ?p))
    :effect (and (not (predicate1 ?p ?f)) (predicate4 ?p ?f))
  )
  (:action action3
    :parameters (?f1 - f ?f2 - f)
    :precondition (and (predicate2 ?f1) (predicate2 ?f2) (predicate5 ?f1 ?f2))
    :effect (and (not (predicate2 ?f1)) (predicate2 ?f2))
  )
  (:action action4
    :parameters (?f1 - f ?f2 - f)
    :precondition (and (predicate2 ?f1) (predicate2 ?f2) (predicate5 ?f1 ?f2))
    :effect (and (not (predicate2 ?f1)) (predicate2 ?f2))
  )
)
```