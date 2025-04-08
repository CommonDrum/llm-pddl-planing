```pddl
(define (domain predicate3)
(:requirements :strips :typing)
(:types
    satellite - object
    instrument - object
    image - object
    location - object
    star - location
    groundstation - location
    planet - location
    phenomenon - location
)
(:predicates
    (predicate2 ?i - instrument ?s - satellite)
    (predicate3 ?s - satellite)
    (predicate5 ?i - image)
    (predicate6 ?s - satellite ?l - location)
    (predicate7 ?i - instrument ?im - image)
    (predicate11 ?s - satellite)
    (predicate12 ?i - instrument ?l - location)
    (predicate14 ?l - location)
    (predicate15 ?i - instrument)
)
(:action action1
    :parameters (?s - satellite ?l1 - location ?l2 - location)
    :precondition (and (predicate3 ?s) (predicate6 ?s ?l1))
    :effect (and (predicate6 ?s ?l2) (not (predicate6 ?s ?l1)))
)
(:action action2
    :parameters (?i - instrument ?s - satellite)
    :precondition (and (predicate15 ?i) (predicate3 ?s))
    :effect (predicate2 ?i ?s)
)
(:action action4
    :parameters (?s - satellite ?i - instrument ?l - location)
    :precondition (and (predicate2 ?i ?s) (predicate6 ?s ?l))
    :effect (predicate12 ?i ?l)
)
(:action action5
    :parameters (?s - satellite ?l - location ?i - instrument ?im - image)
    :precondition (and (predicate2 ?i ?s) (predicate6 ?s ?l) (predicate12 ?i ?l) (predicate7 ?i ?im))
    :effect (predicate5 ?im)
)
)
```