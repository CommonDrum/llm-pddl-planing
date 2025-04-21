(define (domain predicate9)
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
    (predicate9 ?o - oobbjjF)
    (predicate11 ?o - oobbjjC)
    (predicate2 ?o1 - oobbjjC ?o2 - oobbjjB)
    (predicate8 ?o1 - oobbjjC ?o2 - oobbjjG)
    (predicate1 ?o1 - oobbjjC ?o2 - oobbjjF)
    (predicate4 ?o - oobbjjF)
    (predicate3 ?o1 - oobbjjF ?o2 - oobbjjG)
    (predicate12 ?o - oobbjjB)
    (predicate10 ?o - oobbjjG)
    (calibrated ?i - oobbjjC)
    (pointing ?s - oobbjjF ?d - oobbjj)
    (have_image ?d - oobbjj ?i - oobbjjC ?m - oobbjj)
    (supports ?i - oobbjjC ?m - oobbjj)
    (on_board ?i - oobbjjC ?s - oobbjjF)
    (power_avail ?s - oobbjjF)
    (power_on ?i - oobbjjC)
)
(:action action1
    :parameters (?s - oobbjjF ?d1 - oobbjj ?d2 - oobbjj)
    :precondition (and (pointing ?s ?d1))
    :effect (and (not (pointing ?s ?d1)) (pointing ?s ?d2))
)
(:action action2
    :parameters (?i - oobbjjC ?s - oobbjjF)
    :precondition (and (on_board ?i ?s) (power_avail ?s) (not (power_on ?i)))
    :effect (and (power_on ?i) (not (power_avail ?s)))
)
(:action action4
    :parameters (?s - oobbjjF ?i - oobbjjC ?d - oobbjj)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (calibrated ?i))
    :effect (and (have_image ?d ?i ?m) (not (calibrated ?i)))
)
(:action action5
    :parameters (?s - oobbjjF ?d - oobbjj ?i - oobbjjC ?m - oobbjj)
    :precondition (and (pointing ?s ?d) (on_board ?i ?s) (power_on ?i) (supports ?i ?m))
    :effect (and (have_image ?d ?i ?m)))
)
)
