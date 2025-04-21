```pddl
(define (domain domain_name)
(:requirements :strips :typing)
(:types
    object - object_type
    city - object_type
    plane - object_type
    person - object_type
)
(:predicates
    (predicate1 ?o1 - object ?o2 - object)
    (predicate3 ?o1 - object ?o2 - object)
    (predicate4 ?o - object)
    (predicate5 ?o - object)
    (predicate6 ?o - object)
    (predicate7 ?o - object)
    (predicate8 ?o1 - object ?o2 - object)
)
(:action action1
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate1 ?o1 ?o3) (predicate5 ?o1))
    :effect (and (not (predicate1 ?o1 ?o3)) (predicate1 ?o1 ?o2))
)
(:action action2
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (predicate1 ?o1 ?o2) (predicate5 ?o1))
    :effect (and (not (predicate1 ?o1 ?o2)) (predicate1 ?o1 ?o3))
)
(:action action3
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object ?o5 - object)
    :precondition (and (predicate1 ?o1 ?o2) (predicate3 ?o4 ?o5) (predicate8 ?o1 ?o4))
    :effect (and (not (predicate1 ?o1 ?o2)) (predicate1 ?o1 ?o3) (not (predicate8 ?o1 ?o4)) (predicate8 ?o1 ?o5))
)
(:action action4
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object ?o5 - object ?o6 - object)
    :precondition (and (predicate1 ?o1 ?o2) (predicate3 ?o4 ?o5) (predicate3 ?o5 ?o6) (predicate8 ?o1 ?o4))
    :effect (and (not (predicate1 ?o1 ?o2)) (predicate1 ?o1 ?o3) (not (predicate8 ?o1 ?o4)) (predicate8 ?o1 ?o6))
)
(:action action5
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object)
    :precondition (and (predicate1 ?o1 ?o2) (predicate3 ?o3 ?o4))
    :effect (and (not (predicate1 ?o1 ?o2)) (predicate1 ?o1 ?o3) (predicate8 ?o1 ?o4))
)
```