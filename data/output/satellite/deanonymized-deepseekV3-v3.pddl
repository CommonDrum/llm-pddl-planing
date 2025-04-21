(define (domain satellite)
(:requirements :strips :typing)
(:types
    satellite - oobbjj
    instrument - oobbjj
    image - oobbjj
    Star - oobbjj
    GroundStation - oobbjj
    Phenomenon - oobbjj
    Planet - oobbjj
    phenomenon - oobbjj
    star - oobbjj
    groundstation - oobbjj
    planet - oobbjj
)
(:predicates
    (satellite ?o - satellite)
    (instrument ?o - instrument)
    (supports ?o1 - instrument ?o2 - image)
    (calibration_target ?o1 - instrument ?o2 - Star)
    (on_board ?o1 - instrument ?o2 - satellite)
    (power_avail ?o - satellite)
    (pointing ?o1 - satellite ?o2 - Star)
    (mode ?o - image)
    (direction ?o - Star)
    (calibrated ?i - instrument)
    (pointing ?s - satellite ?d - oobbjj)
    (have_image ?d - oobbjj ?i - instrument ?m - oobbjj)
    (supports ?i - instrument ?m - oobbjj)
    (on_board ?i - instrument ?s - satellite)
    (power_avail ?s - satellite)
    (power_on ?i - instrument)
)
(:action turn_to
    :parameters (?s - satellite ?d1 - oobbjj ?d2 - oobbjj)
    :precondition (and (pointing ?s ?d1))
    :effect (and (not (pointing ?s ?d1)) (pointing ?s ?d2))
)
(:action switch_on
    :parameters (?i - instrument ?s - satellite)
    :precondition (and (on_board ?i ?s) (power_avail ?s) (not (power_on ?i)))
    :effect (and (power_on ?i) (not (power_avail ?s)))
)
(:action calibrate
    :parameters (?s - satellite ?i - instrument ?d - oobbjj)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (calibrated ?i))
    :effect (and (have_image ?d ?i ?m) (not (calibrated ?i)))
)
(:action take_image
    :parameters (?s - satellite ?d - oobbjj ?i - instrument ?m - oobbjj)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (supports ?i ?m))
    :effect (and (have_image ?d ?i ?m)))
)
)
