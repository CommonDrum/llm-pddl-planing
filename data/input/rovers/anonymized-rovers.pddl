(define (domain rover)
(:requirements :strips)
(:predicates
	 (at ?var1 ?var2) (at_lander ?var1 ?var2) (can_traverse ?r ?var1 ?var2) (equipped_for_soil_analysis ?r) (equipped_for_rock_analysis ?r) (equipped_for_imaging ?r) (empty ?s) (have_rock_analysis ?r ?w) (have_soil_analysis ?r ?w) (full ?s) (calibrated ?c ?r) (supports ?c ?m) (available ?r) (visible ?w ?p) (have_image ?r ?o ?m) (communicated_soil_data ?w) (communicated_rock_data ?w) (communicated_image_data ?o ?m) (at_soil_sample ?w) (at_rock_sample ?w) (visible_from ?o ?w) (store_of ?s ?r) (calibration_target ?i ?o) (on_board ?i ?r) (channel_free ?l)(rover ?var1) (waypoint ?var1) (store ?var1) (camera ?var1) (mode ?var1) (lander ?var1) (objective ?var1) )
(:action navigate
 :parameters ( ?var1 ?var2 ?z)
 :precondition
	(and (rover ?var1) (waypoint ?var2) (waypoint ?z)  (can_traverse ?var1 ?var2 ?z) (available ?var1) (at ?var1 ?var2) (visible ?var2 ?z))
 :effect
	(and (at ?var1 ?z) (not (at ?var1 ?var2))))

(:action sample_soil
 :parameters ( ?var1 ?s ?p)
 :precondition
	(and (rover ?var1) (store ?s) (waypoint ?p)  (at ?var1 ?p) (at_soil_sample ?p) (equipped_for_soil_analysis ?var1) (store_of ?s ?var1) (empty ?s))
 :effect
	(and (full ?s) (have_soil_analysis ?var1 ?p) (not (empty ?s)) (not (at_soil_sample ?p))))

(:action sample_rock
 :parameters ( ?var1 ?s ?p)
 :precondition
	(and (rover ?var1) (store ?s) (waypoint ?p) (at ?var1 ?p) (at_rock_sample ?p) (equipped_for_rock_analysis ?var1) (store_of ?s ?var1) (empty ?s))
 :effect
	(and (full ?s) (have_rock_analysis ?var1 ?p) (not (empty ?s)) (not (at_rock_sample ?p))))

(:action drop
 :parameters ( ?var1 ?var2)
 :precondition
	(and (rover ?var1) (store ?var2)  (store_of ?var2 ?var1) (full ?var2))
 :effect
	(and (empty ?var2) (not (full ?var2))))

(:action calibrate
 :parameters ( ?r ?i ?t ?w)
 :precondition
	(and (rover ?r) (camera ?i) (objective ?t) (waypoint ?w)  (equipped_for_imaging ?r) (calibration_target ?i ?t) (at ?r ?w) (visible_from ?t ?w) (on_board ?i ?r))
 :effect
	 (calibrated ?i ?r))

(:action take_image
 :parameters ( ?r ?p ?o ?i ?m)
 :precondition
	(and (rover ?r) (waypoint ?p) (objective ?o) (camera ?i) (mode ?m)  (calibrated ?i ?r) (on_board ?i ?r) (equipped_for_imaging ?r) (supports ?i ?m) (visible_from ?o ?p) (at ?r ?p))
 :effect
	(and (have_image ?r ?o ?m) (not (calibrated ?i ?r))))

(:action communicate_soil_data
 :parameters ( ?r ?l ?p ?var1 ?var2)
 :precondition
	(and (rover ?r) (lander ?l) (waypoint ?p) (waypoint ?var1) (waypoint ?var2)  (at ?r ?var1) (at_lander ?l ?var2) (have_soil_analysis ?r ?p) (visible ?var1 ?var2) (available ?r) (channel_free ?l))
 :effect
	(and (channel_free ?l) (communicated_soil_data ?p) (available ?r) (not (available ?r)) (not (channel_free ?l))))

(:action communicate_rock_data
 :parameters ( ?r ?l ?p ?var1 ?var2)
 :precondition
	(and (rover ?r) (lander ?l) (waypoint ?p) (waypoint ?var1) (waypoint ?var2)  (at ?r ?var1) (at_lander ?l ?var2) (have_rock_analysis ?r ?p) (visible ?var1 ?var2) (available ?r) (channel_free ?l))
 :effect
	(and (channel_free ?l) (communicated_rock_data ?p) (available ?r) (not (available ?r)) (not (channel_free ?l))))

(:action communicate_image_data
 :parameters ( ?r ?l ?o ?m ?var1 ?var2)
 :precondition
	(and (rover ?r) (lander ?l) (objective ?o) (mode ?m) (waypoint ?var1) (waypoint ?var2)  (at ?r ?var1) (at_lander ?l ?var2) (have_image ?r ?o ?m) (visible ?var1 ?var2) (available ?r) (channel_free ?l))
 :effect
	(and (channel_free ?l) (communicated_image_data ?o ?m) (available ?r) (not (available ?r)) (not (channel_free ?l))))
)