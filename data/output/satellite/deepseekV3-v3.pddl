(define (domain satellite)
  (:requirements :strips :typing)
  (:types
    satellite - object
    instrument - object
    direction - object
    mode - object
  )
  (:predicates
    (satellite ?s - satellite)
    (instrument ?i - instrument)
    (supports ?i - instrument ?m - mode)
    (calibration_target ?i - instrument ?d - direction)
    (on_board ?i - instrument ?s - satellite)
    (power_avail ?s - satellite)
    (power_on ?i - instrument)
    (pointing ?s - satellite ?d - direction)
    (have_image ?d - direction ?m - mode)
    (calibrated ?i - instrument)
    (mode ?m - mode)
    (direction ?d - direction)
  )
  (:action turn_to
    :parameters (?s - satellite ?d_new - direction ?d_prev - direction)
    :precondition (and
      (satellite ?s)
      (direction ?d_new)
      (direction ?d_prev)
      (pointing ?s ?d_prev)
    )
    :effect (and
      (pointing ?s ?d_new)
      (not (pointing ?s ?d_prev))
    )
  )
  (:action switch_on
    :parameters (?i - instrument ?s - satellite)
    :precondition (and
      (instrument ?i)
      (satellite ?s)
      (on_board ?i ?s)
      (power_avail ?s)
      (not (power_on ?i))
    )
    :effect (and
      (power_on ?i)
      (not (power_avail ?s))
    )
  )
  (:action switch_off
    :parameters (?i - instrument ?s - satellite)
    :precondition (and
      (instrument ?i)
      (satellite ?s)
      (on_board ?i ?s)
      (power_on ?i))
    )
    :effect (and
      (not (power_on ?i))
      (power_avail ?s)
    )
  )
  (:action calibrate
    :parameters (?s - satellite ?i - instrument ?d - direction)
    :precondition (and
      (satellite ?s)
      (instrument ?i)
      (direction ?d)
      (on_board ?i ?s)
      (power_on ?i)
      (pointing ?s ?d)
      (calibration_target ?i ?d))
    )
    :effect (and
      (calibrated ?i))
    )
  )
  (:action take_image
    :parameters (?s - satellite ?d - direction ?i - instrument ?m - mode)
    :precondition (and
      (satellite ?s)
      (direction ?d)
      (instrument ?i)
      (mode ?m)
      (calibrated ?i)
      (on_board ?i ?s)
      (power_on ?i)
      (pointing ?s ?d)
      (supports ?i ?m))
    )
    :effect (and
      (have_image ?d ?m))
    )
  )
)