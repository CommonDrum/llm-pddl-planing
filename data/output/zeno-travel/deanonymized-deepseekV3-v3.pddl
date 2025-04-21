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
    (at ?o1 - object ?o2 - object)
    (next ?o1 - object ?o2 - object)
    (aircraft ?o - object)
    (person ?o - object)
    (city ?o - object)
    (flevel ?o - object)
    (fuellevel ?o1 - object ?o2 - object)
)
(:action board
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (at ?o1 ?o3) (person ?o1))
    :effect (and (not (at ?o1 ?o3)) (at ?o1 ?o2))
)
(:action debark
    :parameters (?o1 - object ?o2 - object ?o3 - object)
    :precondition (and (at ?o1 ?o2) (person ?o1))
    :effect (and (not (at ?o1 ?o2)) (at ?o1 ?o3))
)
(:action fly
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object ?o5 - object)
    :precondition (and (at ?o1 ?o2) (next ?o4 ?o5) (fuellevel ?o1 ?o4))
    :effect (and (not (at ?o1 ?o2)) (at ?o1 ?o3) (not (fuellevel ?o1 ?o4)) (fuellevel ?o1 ?o5))
)
(:action zoom
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object ?o5 - object ?o6 - object)
    :precondition (and (at ?o1 ?o2) (next ?o4 ?o5) (next ?o5 ?o6) (fuellevel ?o1 ?o4))
    :effect (and (not (at ?o1 ?o2)) (at ?o1 ?o3) (not (fuellevel ?o1 ?o4)) (fuellevel ?o1 ?o6))
)
(:action refuel
    :parameters (?o1 - object ?o2 - object ?o3 - object ?o4 - object)
    :precondition (and (at ?o1 ?o2) (next ?o3 ?o4))
    :effect (and (not (at ?o1 ?o2)) (at ?o1 ?o3) (fuellevel ?o1 ?o4))
)
```