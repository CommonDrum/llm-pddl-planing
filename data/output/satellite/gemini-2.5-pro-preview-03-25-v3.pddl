```pddl
(define (domain satellite)
  (:requirements :strips :typing)

  (:types
    satellite - object
    instrument - object
    mode - object
    direction - object
  )

  (:predicates
    ; Static predicates
    (supports ?i - instrument ?m - mode)
    (calibration_target ?i - instrument ?d - direction)
    (on_board ?i - instrument ?s - satellite)

    ; Dynamic predicates
    (power_avail ?s - satellite) ; Satellite has power available for an instrument
    (power_on ?i - instrument)    ; Instrument is powered on
    (calibrated ?i - instrument)  ; Instrument is calibrated
    (pointing ?s - satellite ?d - direction) ; Satellite is pointing towards a direction
    (have_image ?d - direction ?m - mode) ; An image of the direction in the mode has been taken
  )

  (:action turn_to
    :parameters (?s - satellite ?d_new - direction ?d_old - direction)
    :precondition (and
        (pointing ?s ?d_old)
        (not (= ?d_new ?d_old))
    )
    :effect (and
        (pointing ?s ?d_new)
        (not (pointing ?s ?d_old))
    )
  )

  (:action switch_on
    :parameters (?i - instrument ?s - satellite)
    :precondition (and
        (on_board ?i ?s)
        (power_avail ?s)
    )
    :effect (and
        (power_on ?i)
        (not (power_avail ?s))
        (not (calibrated ?i)) ; Instrument needs recalibration after power cycle
    )
  )

  (:action switch_off
    :parameters (?i - instrument ?s - satellite)
    :precondition (and
        (on_board ?i ?s)
        (power_on ?i)
    )
    :effect (and
        (not (power_on ?i))
        (power_avail ?s)
    )
  )

  (:action calibrate
    :parameters (?s - satellite ?i - instrument ?d - direction)
    :precondition (and
        (on_board ?i ?s)
        (calibration_target ?i ?d)
        (pointing ?s ?d)
        (power_on ?i)
        ; Assumes calibration requires the instrument to be powered on,
        ; which implies power_avail was already consumed by switch_on.
    )
    :effect (and
        (calibrated ?i)
    )
  )

  (:action take_image
    :parameters (?s - satellite ?d - direction ?i - instrument ?m - mode)
    :precondition (and
        (calibrated ?i)
        (on_board ?i ?s)
        (supports ?i ?m)
        (power_on ?i)
        (pointing ?s ?d)
        ; Assumes taking image requires the instrument to be powered on,
        ; which implies power_avail was already consumed by switch_on.
    )
    :effect (and
        (have_image ?d ?m)
        ; Based on traces, calibration status seems to persist after taking an image.
        ; Power status also persists.
    )
  )
)
```