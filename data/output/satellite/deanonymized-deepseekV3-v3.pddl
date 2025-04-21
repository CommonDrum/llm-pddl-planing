(define (domain satellite)
(:requirements :strips :typing)
(:types
    oobbjjF - oobbjj
    oobbjjC - oobbjj
    oobbjjB - oobbjj
    oobbjjG - oobbjj
    oobbjjA - oobbjj
    oobbjjD - oobbjj
    oobbjjE - oobbjj
    phenomenon - oobbjj
    star - oobbjj
    groundstation - oobbjj
    planet - oobbjj
)
(:predicates
    (satellite ?o - oobbjjF)
    (instrument ?o - oobbjjC)
    (supports ?o1 - oobbjjC ?o2 - oobbjjB)
    (calibration_target ?o1 - oobbjjC ?o2 - oobbjjG)
    (on_board ?o1 - oobbjjC ?o2 - oobbjjF)
    (power_avail ?o - oobbjjF)
    (pointing ?o1 - oobbjjF ?o2 - oobbjjG)
    (mode ?o - oobbjjB)
    (direction ?o - oobbjjG)
    (calibrated ?i - oobbjjC)
    (pointing ?s - oobbjjF ?d - oobbjj)
    (have_image ?d - oobbjj ?i - oobbjjC ?m - oobbjj)
    (supports ?i - oobbjjC ?m - oobbjj)
    (on_board ?i - oobbjjC ?s - oobbjjF)
    (power_avail ?s - oobbjjF)
    (power_on ?i - oobbjjC)
)
(:action turn_to
    :parameters (?s - oobbjjF ?d1 - oobbjj ?d2 - oobbjj)
    :precondition (and (pointing ?s ?d1))
    :effect (and (not (pointing ?s ?d1)) (pointing ?s ?d2))
)
(:action switch_on
    :parameters (?i - oobbjjC ?s - oobbjjF)
    :precondition (and (on_board ?i ?s) (power_avail ?s) (not (power_on ?i)))
    :effect (and (power_on ?i) (not (power_avail ?s)))
)
(:action calibrate
    :parameters (?s - oobbjjF ?i - oobbjjC ?d - oobbjj)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (calibrated ?i))
    :effect (and (have_image ?d ?i ?m) (not (calibrated ?i)))
)
(:action take_image
    :parameters (?s - oobbjjF ?d - oobbjj ?i - oobbjjC ?m - oobbjj)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (supports ?i ?m))
    :effect (and (have_image ?d ?i ?m)))
)
