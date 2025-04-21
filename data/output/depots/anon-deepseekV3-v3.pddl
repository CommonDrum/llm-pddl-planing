```pddl
(define (domain depots)
  (:requirements :strips :typing)
  (:types
    type4 type5 type6 type9 type10 type7 - object
  )
  (:predicates
    (predicate1 ?x - object ?y - object)
    (predicate2 ?x - object ?y - object)
    (predicate5 ?x - object)
    (predicate6 ?x - object)
  )
  (:action action1
    :parameters (?x - object ?y - object ?z - object)
    :precondition (and (predicate1 ?x ?y))
    :effect (and (not (predicate1 ?x ?y)) (predicate1 ?x ?z))
  )
  (:action action2
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
  (:action action3
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
  (:action action4
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
  (:action action5
    :parameters (?x - object ?y - object ?z - object ?w - object)
    :precondition (and (predicate1 ?x ?w) (predicate2 ?x ?y))
    :effect (and (not (predicate1 ?x ?w)) (not (predicate2 ?x ?y)) (predicate1 ?x ?z) (predicate2 ?x ?z))
  )
)
```