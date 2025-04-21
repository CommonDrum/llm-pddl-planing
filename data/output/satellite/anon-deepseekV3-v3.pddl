```pddl
(define (domain domain_name)
(:requirements :strips :typing)
(:types
    facility - object
    celestial - object
    instrument - object
    mode - object
    phenomenon - object
    groundstation - celestial
    star - celestial
    planet - celestial
)
(:predicates
    (predicate1 ?i - instrument ?f - facility)
    (predicate2 ?i - instrument ?m - mode)
    (predicate3 ?f - facility ?c - celestial)
    (predicate4 ?f - facility)
    (predicate8 ?i - instrument ?c - celestial)
    (predicate9 ?f - facility)
    (predicate10 ?c - celestial)
    (predicate11 ?i - instrument)
    (predicate12 ?m - mode)
)
(:action action1
    :parameters (?f - facility ?c1 - celestial ?c2 - celestial)
    :precondition (and (predicate3 ?f ?c1) (predicate4 ?f))
    :effect (and (not (predicate3 ?f ?c1)) (predicate3 ?f ?c2))
)
(:action action2
    :parameters (?i - instrument ?f - facility)
    :precondition (and (predicate1 ?i ?f) (predicate11 ?i))
    :effect (and (not (predicate1 ?i ?f)))
)
(:action action4
    :parameters (?f - facility ?i - instrument ?c - celestial)
    :precondition (and (predicate3 ?f ?c) (predicate11 ?i) (not (predicate1 ?i ?f)))
    :effect (and (predicate1 ?i ?f) (predicate8 ?i ?c)))
)
(:action action5
    :parameters (?f - facility ?c - celestial ?i - instrument ?m - mode)
    :precondition (and (predicate3 ?f ?c) (predicate1 ?i ?f) (predicate2 ?i ?m) (predicate12 ?m))
    :effect (and (predicate8 ?i ?c)))
)
)
```