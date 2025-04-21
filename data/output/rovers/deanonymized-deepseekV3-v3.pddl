```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    object - physobj
    store - physobj
    agent - physobj
    location - physobj
  )

  (:predicates
    (visible ?x - physobj ?y - physobj)
    (lander ?x - physobj)
    (mode ?x - physobj)
    (waypoint ?x - physobj)
    (at_soil_sample ?x - physobj)
    (at_rock_sample ?x - physobj)
    (at_lander ?x - physobj ?y - physobj)
    (channel_free ?x - physobj)
    (rover ?x - physobj)
    (store ?x - physobj)
    (at ?x - physobj ?y - physobj)
    (available ?x - physobj)
    (store_of ?x - physobj ?y - physobj)
    (empty ?x - physobj)
    (equipped_for_soil_analysis ?x - physobj)
    (equipped_for_imaging ?x - physobj)
    (can_traverse ?x - physobj ?y - physobj ?z - physobj)
    (equipped_for_rock_analysis ?x - physobj)
    (camera ?x - physobj)
    (on_board ?x - physobj ?y - physobj)
    (calibration_target ?x - physobj ?y - physobj)
    (supports ?x - physobj ?y - physobj)
    (objective ?x - physobj)
    (visible_from ?x - physobj ?y - physobj)
    (have_soil_analysis ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
    (have_rock_analysis ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
    (full ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
    (calibrated ?x - physobj ?y - physobj ?z - physobj ?w - physobj)
  )

  (:action navigate
    :parameters (?obj - physobj ?from - physobj ?to - physobj)
    :precondition (and (visible ?from ?to) (at ?obj ?from))
    :effect (and (not (at ?obj ?from)) (at ?obj ?to))
  
  (:action sample_soil
    :parameters (?obj - physobj ?store - physobj ?loc - physobj)
    :precondition (and (store_of ?store ?obj) (empty ?store) (at ?obj ?loc))
    :effect (and (not (at ?obj ?loc)) (available ?obj)))
  
  (:action sample_rock
    :parameters (?obj - physobj ?store - physobj ?loc - physobj)
    :precondition (and (store_of ?store ?obj) (empty ?store) (available ?obj))
    :effect (and (not (available ?obj)) (at ?obj ?loc))
  
  (:action drop
    :parameters (?obj - physobj ?store - physobj)
    :precondition (and (store_of ?store ?obj) (empty ?store) (at ?obj ?loc))
    :effect (and (not (at ?obj ?loc)) (available ?obj))
  
  (:action calibrate
    :parameters (?obj - physobj ?agent - physobj ?target - physobj ?loc - physobj)
    :precondition (and (on_board ?agent ?obj) (visible_from ?target ?loc) (at ?obj ?loc))
    :effect (and (supports ?agent ?x)))
  
  (:action take_image
    :parameters (?obj - physobj ?loc - physobj ?agent - physobj ?target - physobj ?x - physobj)
    :precondition (and (on_board ?agent ?obj) (visible_from ?target ?loc) (at ?obj ?loc) (supports ?agent ?x))
    :effect (and (calibration_target ?agent ?target)))
  
  (:action communicate_soil_data
    :parameters (?obj - physobj ?agent - physobj ?from - physobj ?to - physobj ?dest - physobj)
    :precondition (and (on_board ?agent ?obj) (at ?obj ?from) (visible ?from ?to) (visible ?to ?dest))
    :effect (and (not (at ?obj ?from)) (at ?obj ?to))
  
  (:action communicate_rock_data
    :parameters (?obj - physobj ?agent - physobj ?from - physobj ?to - physobj ?dest - physobj)
    :precondition (and (on_board ?agent ?obj) (at ?obj ?from) (visible ?from ?to) (visible ?to ?dest))
    :effect (and (not (at ?obj ?from)) (at ?obj ?to)))
  
  (:action communicate_image_data
    :parameters (?obj - physobj ?agent - physobj ?target - physobj ?x - physobj ?from - physobj ?to - physobj)
    :precondition (and (on_board ?agent ?obj) (calibration_target ?agent ?target) (supports ?agent ?x) (at ?obj ?from) (visible ?from ?to))
    :effect (and (not (at ?obj ?from)) (at ?obj ?to)))
```