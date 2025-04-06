```pddl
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
    (pointing ?s - satellite ?d - direction)
    (have_image ?d - direction ?m - mode)
    (calibrated ?i - instrument)
  )
  (:action turn_to
    :parameters (?s - satellite ?d_new - direction ?d_prev - direction)
    :precondition (and
      (pointing ?s ?d_prev)
      (not (= ?d_new ?d_prev))
    )
    :effect (and
      (pointing ?s ?d_new)
      (not (pointing ?s ?d_prev))
    )
  )
  (:action switch_on
    :parameters (?i - instrument ?s - satellite)
    :precondition (and
      (on_board ?i ?s)
      (power_avail ?s)
    )
    :effect (and
      (not (power_avail ?s))
  )
  (:action switch_off
    :parameters (?i - instrument ?s - satellite)
    :precondition (and
      (on_board ?i ?s)
      (not (power_avail ?s))
    )
    :effect (and
      (power_avail ?s))
  )
  (:action calibrate
    :parameters (?s - satellite ?i - instrument ?d - direction)
    :precondition (and
      (pointing ?s ?d)
      (calibration_target ?i ?d)
      (on_board ?i ?s)
    )
    :effect (and
      (calibrated ?i))
  )
  (:action take_image
    :parameters (?s - satellite ?d - direction ?i - instrument ?m - mode)
    :precondition (and
      (pointing ?s ?d)
      (calibrated ?i)
      (on_board ?i ?s)
      (supports ?i ?m)
    )
    :effect (and
      (have_image ?d ?m))
  )
)
```