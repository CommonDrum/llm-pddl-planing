(define (domain rover)
(:requirements :strips :typing :equality)
(:types
    object - objecttype
    store - objecttype
    agent - objecttype
    location - objecttype
    item - objecttype
)
(:predicates
    (visible ?l1 - location ?l2 - location)
    (lander ?a - agent)
    (mode ?i - item)
    (waypoint ?l - location)
    (at_soil_sample ?l - location)
    (at_rock_sample ?l - location)
    (at_lander ?a - agent ?l - location)
    (channel_free ?a - agent)
    (rover ?o - object)
    (store ?s - store)
    (at ?o - object ?l - location)
    (available ?o - object)
    (store_of ?s - store ?o - object)
    (empty ?s - store)
    (equipped_for_soil_analysis ?o - object)
    (equipped_for_imaging ?o - object)
    (can_traverse ?o - object ?l1 - location ?l2 - location)
    (equipped_for_rock_analysis ?o - object)
    (camera ?a - agent)
    (on_board ?a - agent ?o - object)
    (calibration_target ?a - agent ?l - location)
    (supports ?a - agent ?i - item)
    (objective ?l - location)
    (visible_from ?l1 - location ?l2 - location)
    (have_rock_analysis ?o - object ?l - location)
    (have_soil_analysis ?o - object ?l - location)
    (full ?o - object ?l - location)
    (calibrated ?o - object ?l - location)
    (have_image ?o - object ?l - location)
    (communicated_soil_data ?o - object ?l - location)
    (communicated_rock_data ?o - object ?l - location)
    (communicated_image_data ?o - object ?l - location)
)
(:action navigate
    :parameters (?o - object ?from - location ?to - location)
    :precondition (and
        (at ?o ?from)
        (visible ?from ?to)
        (can_traverse ?o ?from ?to)
    )
    :effect (and
        (not (at ?o ?from))
        (at ?o ?to)
    )
)
(:action sample_soil
    :parameters (?o - object ?s - store ?l - location)
    :precondition (and
        (at ?o ?l)
        (store_of ?s ?o)
        (empty ?s)
    )
    :effect (and
        (not (at ?o ?l))
)
(:action sample_rock
    :parameters (?o - object ?s - store ?l - location)
    :precondition (and
        (store_of ?s ?o)
        (empty ?s)
    )
    :effect (and
        (at ?o ?l))
)
(:action drop
    :parameters (?o - object ?s - store)
    :precondition (and
        (store_of ?s ?o)
    )
    :effect (and
        (empty ?s))
)
(:action calibrate
    :parameters (?o - object ?a - agent ?l - location ?loc - location)
    :precondition (and
        (at ?o ?loc)
        (on_board ?a ?o)
        (calibration_target ?a ?l)
        (visible_from ?l ?loc)
    )
    :effect (and
        (have_rock_analysis ?o ?l))
)
(:action take_image
    :parameters (?o - object ?loc - location ?a - agent ?agent - agent ?i - item)
    :precondition (and
        (have_rock_analysis ?o ?loc)
        (on_board ?a ?o)
        (calibration_target ?a ?agent)
        (supports ?a ?i)
    )
    :effect (and
        (have_soil_analysis ?o ?agent))
)
(:action communicate_soil_data
    :parameters (?o - object ?a - agent ?from - location ?to - location ?dest - location)
    :precondition (and
        (at ?o ?from)
        (at_lander ?a ?dest)
        (visible ?from ?to)
        (can_traverse ?o ?from ?to)
    )
    :effect (and
        (not (at ?o ?from))
        (at ?o ?to))
)
(:action communicate_rock_data
    :parameters (?o - object ?a - agent ?from - location ?to - location ?dest - location)
    :precondition (and
        (at ?o ?from)
        (at_lander ?a ?dest)
        (visible ?from ?to)
        (can_traverse ?o ?from ?to)
    )
    :effect (and
        (not (at ?o ?from))
        (at ?o ?to))
)
(:action communicate_image_data
    :parameters (?o - object ?a - agent ?agent - agent ?i - item ?from - location ?to - location)
    :precondition (and
        (have_soil_analysis ?o ?agent)
        (on_board ?a ?o)
        (supports ?a ?i)
        (visible ?from ?to)
        (can_traverse ?o ?from ?to)
    )
    :effect (and
        (at ?o ?to))
)
