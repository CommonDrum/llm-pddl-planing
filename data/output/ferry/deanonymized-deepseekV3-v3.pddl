```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object
  )
  (:predicates
    (not-eq ?o1 - object ?o2 - object)
    (car ?o - object)
    (location ?o - object)
    (at-ferry ?o - object)
    (at ?o1 - object ?o2 - object)
    (empty-ferry)
  )
  (:action sail
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (location ?o1) (location ?o2))
    :effect (and (not-eq ?o1 ?o2) (not-eq ?o2 ?o1))
  )
  (:action board
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (car ?o1) (location ?o2))
    :effect (and (at ?o1 ?o2)))
  )
  (:action debark
    :parameters (?o1 - object ?o2 - object)
    :precondition (and (at ?o1 ?o2))
    :effect (and (not (at ?o1 ?o2))))
  )
)
```