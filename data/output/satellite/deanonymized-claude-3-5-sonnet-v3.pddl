(define (domain satellite)
    (:requirements :strips :typing)
    (:types
        satellite
        instrument
        direction
        mode
        calibration_target
    )

    (:predicates
        (on_board ?i - instrument ?s - satellite)
        (supports ?i - instrument ?m - mode)
        (pointing ?s - satellite ?d - direction)
        (power_avail ?s - satellite)
        (calibration_target ?i - instrument ?d - direction)
        (satellite ?s - satellite)
        (direction ?d - direction)
        (instrument ?i - instrument)
        (mode ?m - mode)
    )

    (:action turn_to
        :parameters (?s - satellite ?d1 - direction ?d2 - direction)
        :precondition (and
            (satellite ?s)
            (pointing ?s ?d2)
            (direction ?d1)
            (direction ?d2)
        )
        :effect (and
            (not (pointing ?s ?d2))
            (pointing ?s ?d1)
        )
    )

    (:action switch_on
        :parameters (?i - instrument ?s - satellite)
        :precondition (and
            (instrument ?i)
            (satellite ?s)
            (on_board ?i ?s)
        )
        :effect (and
            (not (on_board ?i ?s))
        )
    )

    (:action calibrate
        :parameters (?s - satellite ?i - instrument ?d - direction)
        :precondition (and
            (pointing ?s ?d)
            (power_avail ?s)
            (instrument ?i)
        )
        :effect (and
            (on_board ?i ?s)
        )
    )

    (:action take_image
        :parameters (?s - satellite ?d - direction ?i - instrument ?m - mode)
        :precondition (and
            (pointing ?s ?d)
            (on_board ?i ?s)
            (supports ?i ?m)
            (mode ?m)
            (calibration_target ?i ?d)
        )
        :effect (and
            (calibration_target ?i ?d)
        )
    )
)