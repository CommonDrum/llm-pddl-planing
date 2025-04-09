```pddl
(define (domain pointing)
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
    (supports ?i - instrument ?s - satellite)
    (pointing ?s - satellite)
    (power_on ?i - image)
    (calibrated ?s - satellite ?l - location)
    (have_image ?i - instrument ?im - image)
    (instrument ?s - satellite)
    (mode ?i - instrument ?l - location)
    (predicate14 ?l - location)
    (predicate15 ?i - instrument)
)
(:action turn_to
    :parameters (?s - satellite ?l1 - location ?l2 - location)
    :precondition (and (pointing ?s) (calibrated ?s ?l1))
    :effect (and (calibrated ?s ?l2) (not (calibrated ?s ?l1)))
)
(:action switch_on
    :parameters (?i - instrument ?s - satellite)
    :precondition (and (predicate15 ?i) (pointing ?s))
    :effect (supports ?i ?s)
)
(:action calibrate
    :parameters (?s - satellite ?i - instrument ?l - location)
    :precondition (and (supports ?i ?s) (calibrated ?s ?l))
    :effect (mode ?i ?l)
)
(:action take_image
    :parameters (?s - satellite ?l - location ?i - instrument ?im - image)
    :precondition (and (supports ?i ?s) (calibrated ?s ?l) (mode ?i ?l) (have_image ?i ?im))
    :effect (power_on ?im)
)
)
```