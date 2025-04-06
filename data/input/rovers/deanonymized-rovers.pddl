```pddl
(define (domain rover)
  (:requirements :strips :typing)
  (:types
    rover - object
    waypoint - object
    store - object
    mode - object
    camera - object
    objective - object
  )
  (:predicates
    (visible ?w1 ?w2 - waypoint)
    (at_lander ?l - object ?w - waypoint)
    (channel_free ?l - object)
    (at ?r - rover ?w - waypoint)
    (available ?r - rover)
    (store_of ?s - store ?r - rover)
    (empty ?s - store)
    (equipped_for_soil_analysis ?r - rover)
    (equipped_for_rock_analysis ?r - rover)
    (equipped_for_imaging ?r - rover)
    (can_traverse ?r - rover ?w1 ?w2 - waypoint)
    (lander ?l - object)
    (mode ?m - mode)
    (waypoint ?w - waypoint)
    (at_soil_sample ?w - waypoint)
    (at_rock_sample ?w - waypoint)
    (on_board ?c - camera ?r - rover)
    (calibration_target ?c - camera ?o - objective)
    (supports ?c - camera ?m - mode)
    (objective ?o - objective)
    (visible_from ?o - objective ?w - waypoint)
    (calibrated ?c - camera ?r - rover)
    (have_soil_analysis ?r - rover ?w - waypoint)
    (have_rock_analysis ?r - rover ?w - waypoint)
    (have_image ?r - rover ?o - objective ?m - mode)
    (full ?s - store)
    (communicated_soil_data ?w - waypoint)
    (communicated_rock_data ?w - waypoint)
    (communicated_image_data ?o - objective ?m - mode)
  )
  (:action navigate
    :parameters (?r - rover ?from ?to - waypoint)
    :precondition (and (at ?r ?from) (can_traverse ?r ?from ?to) (available ?r))
    :effect (and (not (at ?r ?from)) (at ?r ?to))
  (:action sample_soil
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and (at ?r ?w) (at_soil_sample ?w) (store_of ?s ?r) (empty ?s) (equipped_for_soil_analysis ?r))
    :effect (and (not (empty ?s)) (full ?s) (not (at_soil_sample ?w)) (have_soil_analysis ?r ?w)))
  (:action sample_rock
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and (at ?r ?w) (at_rock_sample ?w) (store_of ?s ?r) (empty ?s) (equipped_for_rock_analysis ?r))
    :effect (and (not (empty ?s)) (full ?s) (not (at_rock_sample ?w)) (have_rock_analysis ?r ?w)))
  (:action drop
    :parameters (?r - rover ?s - store)
    :precondition (and (store_of ?s ?r) (full ?s))
    :effect (and (empty ?s) (not (full ?s))))
  (:action calibrate
    :parameters (?r - rover ?c - camera ?o - objective ?w - waypoint)
    :precondition (and (at ?r ?w) (on_board ?c ?r) (calibration_target ?c ?o) (visible_from ?o ?w) (equipped_for_imaging ?r))
    :effect (calibrated ?c ?r))
  (:action take_image
    :parameters (?r - rover ?w - waypoint ?o - objective ?c - camera ?m - mode)
    :precondition (and (at ?r ?w) (calibrated ?c ?r) (on_board ?c ?r) (supports ?c ?m) (visible_from ?o ?w) (equipped_for_imaging ?r))
    :effect (have_image ?r ?o ?m))
  (:action communicate_soil_data
    :parameters (?r - rover ?l - object ?w1 ?w2 ?w3 - waypoint)
    :precondition (and (at ?r ?w1) (at_lander ?l ?w3) (have_soil_analysis ?r ?w2) (visible ?w1 ?w3) (channel_free ?l))
    :effect (and (communicated_soil_data ?w2) (not (channel_free ?l)) (channel_free ?l))
  (:action communicate_rock_data
    :parameters (?r - rover ?l - object ?w1 ?w2 ?w3 - waypoint)
    :precondition (and (at ?r ?w1) (at_lander ?l ?w3) (have_rock_analysis ?r ?w2) (visible ?w1 ?w3) (channel_free ?l))
    :effect (and (communicated_rock_data ?w2) (not (channel_free ?l)) (channel_free ?l))
  (:action communicate_image_data
    :parameters (?r - rover ?l - object ?o - objective ?m - mode ?w1 ?w2 - waypoint)
    :precondition (and (at ?r ?w1) (at_lander ?l ?w2) (have_image ?r ?o ?m) (visible ?w1 ?w2) (channel_free ?l))
    :effect (and (communicated_image_data ?o ?m) (not (channel_free ?l)) (channel_free ?l))
)
```