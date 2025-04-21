```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    type1 - object
    type2 - object
    type3 - object
    type4 - object
    type5 - object
  )
  (:predicates
    (predicate1 ?x - type1 ?y - type1)
    (predicate2 ?x - type2 ?y - type1)
    (predicate3 ?x - type4 ?y - type1)
    (predicate10 ?x - type5 ?y - type2)
    (predicate12 ?x - type5 ?y - type5)
    (predicate11 ?x - type5 ?y - type2)
    (predicate4 ?x - type3 ?y - type1)
    (predicate7 ?x - type3)
    (predicate5 ?x - type1)
    (predicate9 ?x - type4)
  )
  (:action action1
    :parameters (?x - type3 ?y - type1 ?z - type1)
    :precondition (and (predicate4 ?x ?y) (predicate1 ?y ?z))
    :effect (and (predicate4 ?x ?z) (not (predicate4 ?x ?y)))
  )
  (:action action2
    :parameters (?x - type4 ?y - type5 ?z - type3 ?w - type1)
    :precondition (and (predicate9 ?x) (predicate10 ?y ?w) (predicate4 ?z ?w))
    :effect (and (predicate3 ?x ?w) (not (predicate9 ?x)))
  )
  (:action action3
    :parameters (?x - type4 ?y - type5 ?z - type3 ?w - type1)
    :precondition (and (predicate9 ?x) (predicate10 ?y ?w) (predicate4 ?z ?w))
    :effect (and (predicate3 ?x ?w) (not (predicate9 ?x)))
  (:action action4
    :parameters (?x - type4 ?y - type5 ?z - type2 ?w - type5 ?v - type1)
    :precondition (and (predicate3 ?x ?v) (predicate10 ?y ?z) (predicate12 ?w ?y))
    :effect (and (predicate10 ?w ?z) (not (predicate10 ?y ?z)) (not (predicate12 ?w ?y)))
  )
  (:action action5
    :parameters (?x - type4 ?y - type5 ?z - type2 ?w - type5 ?v - type1)
    :precondition (and (predicate3 ?x ?v) (predicate10 ?y ?z) (predicate12 ?w ?y))
    :effect (and (predicate11 ?w ?z) (not (predicate10 ?y ?z)) (not (predicate12 ?w ?y)))
  )
)
```