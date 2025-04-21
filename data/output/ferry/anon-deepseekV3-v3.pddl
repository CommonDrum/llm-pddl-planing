```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object
  )
  (:predicates
    (predicate1 ?o1 - object ?o2 - object)
    (predicate2 ?o - object)
    (predicate3 ?o - object)
    (predicate4 ?o - object)
    (predicate5 ?o1 - object ?o2 - object)
    (predicate6)
  )
  (:action action1
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (predicate3 ?o1) (predicate3 ?o2))
    :effect (and (predicate1 ?o1 ?o2) (predicate1 ?o2 ?o1))
  )
  (:action action2
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (predicate2 ?o1) (predicate3 ?o2))
    :effect (and (predicate5 ?o1 ?o2)))
  )
  (:action action3
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (predicate5 ?o1 ?o2))
    :effect (and (not (predicate5 ?o1 ?o2))))
  )
)
```