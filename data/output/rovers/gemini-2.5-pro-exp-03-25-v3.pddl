```pddl
(define (domain rover)
  (:requirements :strips :typing)
  (:types
    rover lander camera mode waypoint objective store - object
  )

  (:predicates
    (at ?r - rover ?w - waypoint)
    (at_lander ?l - lander ?w - waypoint)
    (can_traverse ?r - rover ?w1 - waypoint ?w2 - waypoint)
    (equipped_for_soil_analysis ?r - rover)
    (equipped_for_rock_analysis ?r - rover)
    (equipped_for_imaging ?r - rover)
    (empty ?s - store)
    (have_rock_analysis ?r - rover ?w - waypoint)
    (have_soil_analysis ?r - rover ?w - waypoint)
    (full ?s - store)
    (calibrated ?c - camera)
    (supports ?c - camera ?m - mode)
    (on_board ?c - camera ?r - rover)
    (calibration_target ?c - camera ?o - objective)
    (have_image ?r - rover ?o - objective ?m - mode)
    (visible ?w1 - waypoint ?w2 - waypoint)
    (visible_from ?o - objective ?w - waypoint)
    (at_soil_sample ?w - waypoint)
    (at_rock_sample ?w - waypoint)
    (channel_free ?l - lander)
    (store_of ?s - store ?r - rover)
    (communicated_soil_data ?w - waypoint)
    (communicated_rock_data ?w - waypoint)
    (communicated_image_data ?o - objective ?m - mode)
    ; Removed 'available' predicate as it seemed redundant with instantaneous communication
  )

  (:action navigate
    :parameters (?r - rover ?x - waypoint ?y - waypoint)
    :precondition (and
      (can_traverse ?r ?x ?y)
      (at ?r ?x)
      (visible ?x ?y) ; Assuming visibility is required for traversal, though can_traverse might imply it
    )
    :effect (and
      (not (at ?r ?x))
      (at ?r ?y)
    )
  )

  (:action sample_soil
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and
      (at ?r ?w)
      (at_soil_sample ?w)
      (equipped_for_soil_analysis ?r)
      (store_of ?s ?r)
      (empty ?s)
    )
    :effect (and
      (not (empty ?s))
      (full ?s)
      (have_soil_analysis ?r ?w)
      (not (at_soil_sample ?w))
    )
  )

  (:action sample_rock
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and
      (at ?r ?w)
      (at_rock_sample ?w)
      (equipped_for_rock_analysis ?r)
      (store_of ?s ?r)
      (empty ?s)
    )
    :effect (and
      (not (empty ?s))
      (full ?s)
      (have_rock_analysis ?r ?w)
      (not (at_rock_sample ?w))
    )
  )

  (:action drop
    :parameters (?r - rover ?s - store)
    :precondition (and
      (store_of ?s ?r)
      (full ?s)
    )
    :effect (and
      (not (full ?s))
      (empty ?s)
      ; Assuming drop removes any analysis data held
      (forall (?w - waypoint) (when (have_soil_analysis ?r ?w) (not (have_soil_analysis ?r ?w))))
      (forall (?w - waypoint) (when (have_rock_analysis ?r ?w) (not (have_rock_analysis ?r ?w))))
    )
  )

  (:action calibrate
    :parameters (?r - rover ?c - camera ?t - objective ?w - waypoint)
    :precondition (and
      (equipped_for_imaging ?r)
      (calibration_target ?c ?t)
      (at ?r ?w)
      (visible_from ?t ?w)
      (on_board ?c ?r)
    )
    :effect (and
      (calibrated ?c)
    )
  )

  (:action take_image
    :parameters (?r - rover ?l - waypoint ?t - objective ?c - camera ?m - mode)
    :precondition (and
      (calibrated ?c)
      (on_board ?c ?r)
      (equipped_for_imaging ?r)
      (supports ?c ?m)
      (visible_from ?t ?l)
      (at ?r ?l)
    )
    :effect (and
      (have_image ?r ?t ?m)
      (not (calibrated ?c))
    )
  )

  (:action communicate_soil_data
    :parameters (?r - rover ?l - lander ?w - waypoint ?p - waypoint ?a - waypoint ?s - store)
    :precondition (and
      (at ?r ?p)
      (at_lander ?l ?a)
      (have_soil_analysis ?r ?w)
      (visible ?p ?a)
      (channel_free ?l)
      (store_of ?s ?r)
      (full ?s) ; Store must be full with the sample data
    )
    :effect (and
      (not (channel_free ?l)) ; Channel busy during communication
      (not (have_soil_analysis ?r ?w))
      (not (full ?s)) ; Store emptied after communication
      (empty ?s)
      (communicated_soil_data ?w)
      (channel_free ?l) ; Channel free after communication
    )
  )

  (:action communicate_rock_data
    :parameters (?r - rover ?l - lander ?w - waypoint ?p - waypoint ?a - waypoint ?s - store)
    :precondition (and
      (at ?r ?p)
      (at_lander ?l ?a)
      (have_rock_analysis ?r ?w)
      (visible ?p ?a)
      (channel_free ?l)
      (store_of ?s ?r)
      (full ?s) ; Store must be full with the sample data
    )
    :effect (and
      (not (channel_free ?l)) ; Channel busy during communication
      (not (have_rock_analysis ?r ?w))
      (not (full ?s)) ; Store emptied after communication
      (empty ?s)
      (communicated_rock_data ?w)
      (channel_free ?l) ; Channel free after communication
    )
  )

  (:action communicate_image_data
    :parameters (?r - rover ?l - lander ?o - objective ?m - mode ?p - waypoint ?a - waypoint)
    :precondition (and
      (at ?r ?p)
      (at_lander ?l ?a)
      (have_image ?r ?o ?m)
      (visible ?p ?a)
      (channel_free ?l)
    )
    :effect (and
      (not (channel_free ?l)) ; Channel busy during communication
      (not (have_image ?r ?o ?m))
      (communicated_image_data ?o ?m)
      (channel_free ?l) ; Channel free after communication
    )
  )
)
```