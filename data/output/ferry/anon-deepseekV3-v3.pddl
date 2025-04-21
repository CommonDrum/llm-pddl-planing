```pddl
(define (domain ferry)
  (:requirements :strips :typing)
  (:types
    object - object_type
    location - object_type
  )
  (:predicates
    (predicate1 ?o1 - object ?o2 - object)
    (predicate2 ?o - object)
    (predicate3 ?o - object)
    (predicate4 ?o - object)
    (predicate5 ?o1 - object ?o2 - object)
    (predicate6)
    (at ?o - object ?l - location)
    (connected ?l1 - location ?l2 - location)
  )
  (:action action1
    :parameters (?from - location ?to - location)
    :precondition (and (connected ?from ?to))
    :effect (and)
  )
  (:action action2
    :parameters (?obj - object ?loc - location)
    :precondition (and (predicate2 ?obj))
    :effect (and (at ?obj ?loc))
  )
  (:action action3
    :parameters (?obj - object ?loc - location)
    :precondition (and (predicate2 ?obj) (predicate5 ?obj ?loc))
    :effect (and (at ?obj ?loc))
  )
)
```