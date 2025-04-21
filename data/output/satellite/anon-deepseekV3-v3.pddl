```pddl
(define (domain predicate9)
(:requirements :strips :typing)
(:types
    objectF - object
    objectC - object
    objectB - object
    objectG - object
    objectA - object
    objectD - object
    objectE - object
    phenomenon - object
    star - object
    groundstation - object
    planet - object
)
(:predicates
    (predicate9 ?o - objectF)
    (predicate11 ?o - objectC)
    (predicate2 ?o1 - objectC ?o2 - objectB)
    (predicate8 ?o1 - objectC ?o2 - objectG)
    (predicate1 ?o1 - objectC ?o2 - objectF)
    (predicate4 ?o - objectF)
    (predicate3 ?o1 - objectF ?o2 - objectG)
    (predicate12 ?o - objectB)
    (predicate10 ?o - objectG)
    (calibrated ?i - objectC)
    (pointing ?s - objectF ?d - object)
    (have_image ?d - object ?i - objectC ?m - object)
    (supports ?i - objectC ?m - object)
    (on_board ?i - objectC ?s - objectF)
    (power_avail ?s - objectF)
    (power_on ?i - objectC)
)
(:action action1
    :parameters (?s - objectF ?d1 - object ?d2 - object)
    :precondition (and (pointing ?s ?d1))
    :effect (and (not (pointing ?s ?d1)) (pointing ?s ?d2))
)
(:action action2
    :parameters (?i - objectC ?s - objectF)
    :precondition (and (on_board ?i ?s) (power_avail ?s) (not (power_on ?i)))
    :effect (and (power_on ?i) (not (power_avail ?s)))
)
(:action action4
    :parameters (?s - objectF ?i - objectC ?d - object)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (calibrated ?i))
    :effect (and (have_image ?d ?i ?m) (not (calibrated ?i)))
)
(:action action5
    :parameters (?s - objectF ?d - object ?i - objectC ?m - object)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (supports ?i ?m))
    :effect (and (have_image ?d ?i ?m)))
)
)
```