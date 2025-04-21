```pddl
(define (domain domain_name)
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
    :precondition (predicate2 ?x)
    :effect (predicate3 ?x)
  )
  (:action action2
    :parameters (?x - type1)
    :precondition (predicate3 ?x)
    :effect (predicate2 ?x)
  )
  (:action action3
    :parameters (?x - type1 ?y - type1)
    :precondition (and (predicate3 ?x) (predicate3 ?y))
    :effect (and (predicate1 ?x ?y) (not (predicate3 ?x)))
  )
  (:action action4
    :parameters (?x - type1 ?y - type1)
    :precondition (and (predicate3 ?x) (predicate3 ?y))
    :effect (and (predicate1 ?x ?y) (not (predicate3 ?x)) (not (predicate3 ?y)))
  )
)
```