```pddl
(define (domain domain_name)
    (:requirements :strips :typing)

    (:types
        satellite - object
        instrument - object
        mode - object
        direction - object
    )

    (:predicates
        (on_board ?i - instrument ?s - satellite) ; Instrument ?i is on satellite ?s (on_board)
        (supports ?i - instrument ?m - mode) ; Instrument ?i supports mode ?m (supports)
        (pointing ?s - satellite ?d - direction) ; Satellite ?s is pointing at direction ?d (pointing)
        (power_on ?s - satellite) ; Satellite ?s is powered on (power_avail)
        (calibration_target ?i - instrument ?d - direction) ; Direction ?d is a calibration target for instrument ?i (calibration_target)
        ; satellite seems static/unused in actions
        ; direction is a type check
        (power_on ?i - instrument) ; Instrument ?i is powered on (instrument)
        ; mode is a type check
        (calibrated ?i - instrument) ; Instrument ?i is calibrated (inferred)
        (have_image ?d - direction ?m - mode) ; An image of direction ?d in mode ?m has been taken (inferred)
    )

    (:action turn_to ; turn_to
        :parameters (?s - satellite ?d_new - direction ?d_old - direction)
        :precondition (and
            (pointing ?s ?d_old)
            (power_on ?s)
        )
        :effect (and
            (pointing ?s ?d_new)
            (not (pointing ?s ?d_old))
        )
    )

    (:action switch_off ; switch_on
        :parameters (?i - instrument ?s - satellite)
        :precondition (and
            (on_board ?i ?s)
            (power_on ?i)
            (power_on ?s)
        )
        :effect (and
            (not (power_on ?i))
            (not (calibrated ?i)) ; Switching off loses calibration
        )
    )

    (:action switch_on_calibrate ; calibrate
        :parameters (?s - satellite ?i - instrument ?d - direction)
        :precondition (and
            (on_board ?i ?s)
            (calibration_target ?i ?d)
            (pointing ?s ?d)
            (power_on ?s)
            (not (power_on ?i))
        )
        :effect (and
            (power_on ?i)
            (calibrated ?i)
        )
    )

    (:action take_image ; take_image
        :parameters (?s - satellite ?d - direction ?i - instrument ?m - mode)
        :precondition (and
            (calibrated ?i)
            (power_on ?s)
            (power_on ?i)
            (pointing ?s ?d)
            (supports ?i ?m)
            (on_board ?i ?s)
        )
        :effect (and
            (have_image ?d ?m)
            (not (calibrated ?i)) ; Taking an image requires recalibration
        )
    )
)
```