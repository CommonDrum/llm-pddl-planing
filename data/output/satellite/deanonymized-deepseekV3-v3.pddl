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
    (on_board ?i - instrument ?f - facility)
    (supports ?i - instrument ?m - mode)
    (pointing ?f - facility ?c - celestial)
    (power_avail ?f - facility)
    (calibration_target ?i - instrument ?c - celestial)
    (satellite ?f - facility)
    (direction ?c - celestial)
    (instrument ?i - instrument)
    (mode ?m - mode)
)
(:action turn_to
    :parameters (?f - facility ?c1 - celestial ?c2 - celestial)
    :precondition (and (pointing ?f ?c1) (power_avail ?f))
    :effect (and (not (pointing ?f ?c1)) (pointing ?f ?c2))
)
(:action switch_on
    :parameters (?i - instrument ?f - facility)
    :precondition (and (on_board ?i ?f) (instrument ?i))
    :effect (and (not (on_board ?i ?f)))
)
(:action calibrate
    :parameters (?f - facility ?i - instrument ?c - celestial)
    :precondition (and (pointing ?f ?c) (instrument ?i) (not (on_board ?i ?f)))
    :effect (and (on_board ?i ?f) (calibration_target ?i ?c)))
)
(:action take_image
    :parameters (?f - facility ?c - celestial ?i - instrument ?m - mode)
    :precondition (and (pointing ?f ?c) (on_board ?i ?f) (supports ?i ?m) (mode ?m))
    :effect (and (calibration_target ?i ?c)))
)
)
```