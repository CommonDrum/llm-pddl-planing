(define (domain satellite)
(:requirements :strips :typing)
(:types
    object
)
(:predicates
    (on_board ?x ?y)
    (supports ?x ?y)
    (pointing ?x ?y)
    (power_avail ?x)
    (calibration_target ?x ?y)
    (satellite ?x)
    (direction ?x)
    (instrument ?x)
    (mode ?x)
)
(:action turn_to
    :parameters (?x ?y ?z)
    :precondition (and
        (satellite ?x)
        (power_avail ?x)
    )
    :effect (and)
)

(:action switch_on
    :parameters (?x ?y)
    :precondition (and
        (instrument ?x)
        (satellite ?y)
        (power_avail ?y)
    )
    :effect (and
        (on_board ?x ?y)
    )
)

(:action calibrate
    :parameters (?x ?y ?z)
    :precondition (and
        (satellite ?x)
        (instrument ?y)
        (on_board ?y ?x)
    )
    :effect (and)
)

(:action take_image
    :parameters (?x ?y ?z ?w)
    :precondition (and
        (satellite ?x)
        (instrument ?z)
        (mode ?w)
        (on_board ?z ?x)
    )
    :effect (and)
)
)