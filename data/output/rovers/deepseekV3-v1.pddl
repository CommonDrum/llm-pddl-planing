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
    (lander ?l - object)
    (mode ?m - mode)
    (waypoint ?w - waypoint)
    (at_soil_sample ?w - waypoint)
    (at_rock_sample ?w - waypoint)
    (at_lander ?l ?w - waypoint)
    (channel_free ?l - object)
    (rover ?r - rover)
    (store ?s - store)
    (at ?r - rover ?w - waypoint)
    (available ?r - rover)
    (store_of ?s - store ?r - rover)
    (empty ?s - store)
    (equipped_for_soil_analysis ?r - rover)
    (equipped_for_rock_analysis ?r - rover)
    (equipped_for_imaging ?r - rover)
    (can_traverse ?r - rover ?w1 ?w2 - waypoint)
    (camera ?c - camera)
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
  )
  (:action sample_soil
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and (rover ?r) (store ?s) (store_of ?s ?r) (empty ?s) (at ?r ?w) (at_soil_sample ?w) (equipped_for_soil_analysis ?r))
    :effect (and (not (empty ?s)) (full ?s) (have_soil_analysis ?r ?w) (not (at_soil_sample ?w)))
  )
  (:action sample_rock
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and (rover ?r) (store ?s) (store_of ?s ?r) (empty ?s) (at ?r ?w) (at_rock_sample ?w) (equipped_for_rock_analysis ?r))
    :effect (and (not (empty ?s)) (full ?s) (have_rock_analysis ?r ?w) (not (at_rock_sample ?w)))
  )
  (:action drop
    :parameters (?r - rover ?s - store)
    :precondition (and (rover ?r) (store ?s) (store_of ?s ?r) (full ?s))
    :effect (and (empty ?s) (not (full ?s)))
  )
  (:action navigate
    :parameters (?r - rover ?from ?to - waypoint)
    :precondition (and (rover ?r) (waypoint ?from) (waypoint ?to) (at ?r ?from) (can_traverse ?r ?from ?to))
    :effect (and (not (at ?r ?from)) (at ?r ?to))
  )
  (:action calibrate
    :parameters (?r - rover ?c - camera ?o - objective ?w - waypoint)
    :precondition (and (rover ?r) (camera ?c) (objective ?o) (waypoint ?w) (on_board ?c ?r) (at ?r ?w) (visible_from ?o ?w) (calibration_target ?c ?o))
    :effect (calibrated ?c ?r)
  )
  (:action take_image
    :parameters (?r - rover ?w - waypoint ?o - objective ?c - camera ?m - mode)
    :precondition (and (rover ?r) (waypoint ?w) (objective ?o) (camera ?c) (mode ?m) (on_board ?c ?r) (calibrated ?c ?r) (at ?r ?w) (visible_from ?o ?w) (supports ?c ?m))
    :effect (have_image ?r ?o ?m)
  )
  (:action communicate_soil_data
    :parameters (?r - rover ?l - object ?w1 ?w2 ?w3 - waypoint)
    :precondition (and (rover ?r) (lander ?l) (waypoint ?w1) (waypoint ?w2) (waypoint ?w3) (have_soil_analysis ?r ?w1) (at ?r ?w2) (at_lander ?l ?w3) (visible ?w2 ?w3) (channel_free ?l))
    :effect (and (channel_free ?l) (not (have_soil_analysis ?r ?w1)))
  )
  (:action communicate_rock_data
    :parameters (?r - rover ?l - object ?w1 ?w2 ?w3 - waypoint)
    :precondition (and (rover ?r) (lander ?l) (waypoint ?w1) (waypoint ?w2) (waypoint ?w3) (have_rock_analysis ?r ?w1) (at ?r ?w2) (at_lander ?l ?w3) (visible ?w2 ?w3) (channel_free ?l))
    :effect (and (channel_free ?l) (not (have_rock_analysis ?r ?w1)))
  )
  (:action communicate_image_data
    :parameters (?r - rover ?l - object ?o - objective ?m - mode ?w1 ?w2 - waypoint)
    :precondition (and (rover ?r) (lander ?l) (objective ?o) (mode ?m) (waypoint ?w1) (waypoint ?w2) (have_image ?r ?o ?m) (at ?r ?w1) (at_lander ?l ?w2) (visible ?w1 ?w2) (channel_free ?l))
    :effect (and (channel_free ?l) (not (have_image ?r ?o ?m)))
  )
)
```