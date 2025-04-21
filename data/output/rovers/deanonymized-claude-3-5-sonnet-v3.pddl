(define (domain rover)
(:requirements :strips :typing)
(:types
    object
)
(:predicates
    (at ?obj1 ?obj2)
    (at_lander ?obj1 ?obj2)
    (can_traverse ?obj1 ?obj2 ?obj3)
    (equipped_for_soil_analysis ?obj)
    (equipped_for_rock_analysis ?obj)
    (equipped_for_imaging ?obj)
    (empty ?obj)
    (supports ?obj1 ?obj2)
    (available ?obj)
    (visible ?obj1 ?obj2)
    (at_soil_sample ?obj)
    (at_rock_sample ?obj)
    (visible_from ?obj1 ?obj2)
    (store_of ?obj1 ?obj2)
    (calibration_target ?obj1 ?obj2)
    (on_board ?obj1 ?obj2)
    (channel_free ?obj)
    (rover ?obj)
    (waypoint ?obj)
    (store ?obj)
    (camera ?obj)
    (mode ?obj)
    (lander ?obj)
    (objective ?obj)
)

(:action navigate
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (available ?obj1)
        (visible ?obj2 ?obj3)
    )
    :effect (and
        (at ?obj1 ?obj3)
    )
)

(:action sample_soil
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (available ?obj1)
        (store ?obj2)
        (store_of ?obj2 ?obj1)
    )
    :effect (and
        (at ?obj1 ?obj3)
    )
)

(:action sample_rock
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (available ?obj1)
        (store ?obj2)
        (store_of ?obj2 ?obj1)
    )
    :effect (and
        (at ?obj1 ?obj3)
    )
)

(:action drop
    :parameters (?obj1 ?obj2)
    :precondition (and
        (available ?obj1)
        (store ?obj2)
        (store_of ?obj2 ?obj1)
    )
    :effect (and)
)

(:action calibrate
    :parameters (?obj1 ?obj2 ?obj3 ?obj4)
    :precondition (and
        (available ?obj1)
        (camera ?obj2)
        (objective ?obj3)
    )
    :effect (and)
)

(:action take_image
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (available ?obj1)
        (objective ?obj3)
        (camera ?obj4)
        (mode ?obj5)
    )
    :effect (and)
)

(:action communicate_soil_data
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (lander ?obj2)
        (available ?obj1)
        (visible ?obj4 ?obj5)
    )
    :effect (and)
)

(:action communicate_rock_data
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (lander ?obj2)
        (available ?obj1)
        (visible ?obj4 ?obj5)
    )
    :effect (and)
)

(:action communicate_image_data