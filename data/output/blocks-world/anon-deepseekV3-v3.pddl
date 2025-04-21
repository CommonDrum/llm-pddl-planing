```pddl
(define (domain blocks)
  (:requirements :strips :typing)
  (:types type1)
  (:predicates 
    (predicate1 ?x - type1 ?y - type1)
    (predicate2 ?x - type1)
    (predicate3 ?x - type1)
    (predicate4)
  )
  (:action action1
    :parameters (?x - type1)
    :precondition (predicate3 ?x)
    :effect (and (predicate2 ?x) (not (predicate3 ?x)))
  )
  (:action action2
    :parameters (?x - type1)
    :precondition (predicate2 ?x)
    :effect (and (predicate3 ?x) (not (predicate2 ?x)))
  )
  (:action action3
    :parameters (?x - type1 ?y - type1)
    :precondition (and (predicate3 ?x) (predicate2 ?y))
    :effect (and (predicate1 ?x ?y) (not (predicate3 ?x)) (not (predicate2 ?y))))
  )
  (:action action4
    :parameters (?x - type1 ?y - type1)
    :precondition (and (predicate1 ?x ?y) (predicate3 ?x) (predicate2 ?y))
    :effect (and (not (predicate1 ?x ?y)) (predicate2 ?x) (predicate3 ?y)))
  )
)
```