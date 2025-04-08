```pddl
(define (domain predicate36)
  (:requirements :strips :typing)
  (:types
    rover - object
    waypoint - object
    store - object
    camera - object
    mode - object
    objective - object
  )
  (:predicates
    (predicate30 ?w1 - waypoint ?w2 - waypoint)
    (predicate29 ?g - object)
    (predicate3 ?m - mode)
    (predicate26 ?w - waypoint)
    (predicate13 ?w - waypoint)
    (predicate34 ?w - waypoint)
    (predicate24 ?g - object ?w - waypoint)
    (predicate33 ?g - object)
    (predicate36 ?r - rover)
    (predicate11 ?s - store)
    (predicate19 ?r - rover ?w - waypoint)
    (predicate12 ?r - rover)
    (predicate2 ?s - store ?r - rover)
    (predicate28 ?s - store)
    (predicate35 ?r - rover)
    (predicate4 ?r - rover)
    (predicate5 ?r - rover ?w1 - waypoint ?w2 - waypoint)
    (predicate37 ?r - rover)
    (predicate9 ?c - camera)
    (predicate1 ?c - camera ?r - rover)
    (predicate27 ?c - camera ?o - objective)
    (predicate25 ?c - camera ?m - mode)
    (predicate17 ?o - objective)
    (predicate31 ?o - objective ?w - waypoint)
    (at ?r - rover ?w - waypoint)
    (available ?r - rover)
    (can_traverse ?r - rover ?w1 - waypoint ?w2 - waypoint)
    (equipped_for_imaging ?r - rover)
    (equipped_for_soil_analysis ?r - rover)
    (equipped_for_rock_analysis ?r - rover)
    (empty ?s - store)
    (full ?s - store)
    (have_rock_analysis ?r - rover ?w - waypoint)
    (have_soil_analysis ?r - rover ?w - waypoint)
    (have_image ?r - rover ?o - objective ?m - mode)
    (calibrated ?c - camera ?r - rover)
    (supports ?c - camera ?m - mode)
    (visible_from ?o - objective ?w - waypoint)
    (store_of ?s - store ?r - rover)
    (on_board ?c - camera ?r - rover)
    (calibration_target ?c - camera ?o - objective)
    (visible ?w1 - waypoint ?w2 - waypoint)
    (at_lander ?g - object ?w - waypoint)
    (channel_free ?g - object)
  )
  (:action action1
    :parameters (?r - rover ?w1 - waypoint ?w2 - waypoint)
    :precondition (and (at ?r ?w1) (can_traverse ?r ?w1 ?w2))
    :effect (and (not (at ?r ?w1)) (at ?r ?w2))
  (:action action2
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and (at ?r ?w) (store_of ?s ?r) (full ?s))
    :effect (and (empty ?s) (have_rock_analysis ?r ?w)))
  (:action action3
    :parameters (?r - rover ?s - store ?w - waypoint)
    :precondition (and (at ?r ?w) (store_of ?s ?r) (empty ?s))
    :effect (and (full ?s) (not (have_rock_analysis ?r ?w))))
  (:action action4
    :parameters (?r - rover ?s - store)
    :precondition (and (store_of ?s ?r) (full ?s))
    :effect (and (empty ?s) (not (have_soil_analysis ?r ?w))))
  (:action action5
    :parameters (?r - rover ?c - camera ?o - objective ?w - waypoint)
    :precondition (and (at ?r ?w) (on_board ?c ?r) (calibration_target ?c ?o) (visible_from ?o ?w))
    :effect (and (calibrated ?c ?r)))
  (:action action6
    :parameters (?r - rover ?w - waypoint ?o - objective ?c - camera ?m - mode)
    :precondition (and (at ?r ?w) (on_board ?c ?r) (calibrated ?c ?r) (supports ?c ?m) (visible_from ?o ?w))
    :effect (and (have_image ?r ?o ?m)))
  (:action action7
    :parameters (?r - rover ?g - object ?w1 - waypoint ?w2 - waypoint ?w3 - waypoint)
    :precondition (and (at ?r ?w1) (at_lander ?g ?w3) (channel_free ?g) (can_traverse ?r ?w1 ?w2))
    :effect (and (not (at ?r ?w1)) (at ?r ?w2) (not (channel_free ?g)))
  (:action action8
    :parameters (?r - rover ?g - object ?w1 - waypoint ?w2 - waypoint ?w3 - waypoint)
    :precondition (and (at ?r ?w1) (at_lander ?g ?w3) (channel_free ?g) (can_traverse ?r ?w1 ?w2))
    :effect (and (not (at ?r ?w1)) (at ?r ?w2) (not (channel_free ?g)))
  (:action action9
    :parameters (?r - rover ?g - object ?o - objective ?m - mode ?w1 - waypoint ?w2 - waypoint)
    :precondition (and (at ?r ?w1) (have_image ?r ?o ?m) (at_lander ?g ?w2) (channel_free ?g))
    :effect (and (not (have_image ?r ?o ?m)) (not (channel_free ?g)))
)
```