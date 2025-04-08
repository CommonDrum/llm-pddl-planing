```pddl
(define (domain blocks)
  (:requirements :strips :typing)
  (:types type1)
  (:predicates 
    (predicate1 ?x - type1)
    (predicate2)
    (predicate4 ?x - type1)
    (predicate5 ?x ?y - type1)
  )
  (:action action1
    :parameters (?x - type1)
    :precondition (and (predicate4 ?x))
    :effect (and (predicate1 ?x) (not (predicate4 ?x)))
  )
  (:action action2
    :parameters (?x - type1)
    :precondition (and (predicate1 ?x))
    :effect (and (predicate4 ?x) (not (predicate1 ?x)))
  )
  (:action action3
    :parameters (?x ?y - type1)
    :precondition (and (predicate1 ?x) (predicate1 ?y))
    :effect (and (predicate5 ?x ?y) (not (predicate1 ?x)))
  )
  (:action action4
    :parameters (?x ?y - type1)
    :precondition (and (predicate1 ?x) (predicate1 ?y))
    :effect (and (predicate5 ?x ?y))
  )
)
```