;; logistics domain Typed version.

(define (domain logistics)
  (:requirements :strips :typing) 
  (:types type1 type17 type9 - type5
          type6 type13 - type9
          type10 type11 - type13
          type14 type15 - type17
  )
  (:predicates 
	(intype16type1 ?loc - type17 ?type1 - type1) 
	(predicate2 ?obj - type9 ?loc - type17) 
	(predicate1 ?pkg - type6 ?veh - type13)
  )
  (:action LOADtype16TRUCK
    :parameters (?pkg - type6 ?type10 - type10 ?loc - type17)
    :precondition (and (predicate2 ?type10 ?loc) (predicate2 ?pkg ?loc))
    :effect (and (not (predicate2 ?pkg ?loc)) (predicate1 ?pkg ?type10))
  )
  (:action LOADtype16AIRPLANE
   :parameters (?pkg - type6 ?type11 - type11 ?loc - type17)
   :precondition (and (predicate2 ?pkg ?loc) (predicate2 ?type11 ?loc))
   :effect (and (not (predicate2 ?pkg ?loc)) (predicate1 ?pkg ?type11))
  )
  (:action UNLOADtype16TRUCK
   :parameters (?pkg - type6 ?type10 - type10 ?loc - type17)
   :precondition (and (predicate2 ?type10 ?loc) (predicate1 ?pkg ?type10))
   :effect (and (not (predicate1 ?pkg ?type10)) (predicate2 ?pkg ?loc))
  )
  (:action UNLOADtype16AIRPLANE
   :parameters (?pkg - type6 ?type11 - type11 ?loc - type17)
   :precondition (and (predicate1 ?pkg ?type11) (predicate2 ?type11 ?loc))
   :effect (and (not (predicate1 ?pkg ?type11)) (predicate2 ?pkg ?loc))
  )
  (:action DRIVEtype16TRUCK
   :parameters (?type10 - type10 ?loc_from - type17 ?loc_to - type17 ?type1 - type1)
   :precondition (and (not (= ?loc_from ?loc_to)) (predicate2 ?type10 ?loc_from) (intype16type1 ?loc_from ?type1) (intype16type1 ?loc_to ?type1))
   :effect (and (not (predicate2 ?type10 ?loc_from)) (predicate2 ?type10 ?loc_to))
  )
  (:action FLYtype16AIRPLANE
   :parameters (?type11 - type11 ?loc_from - type14 ?loc_to - type14)
   :precondition (and (not (= ?loc_from ?loc_to)) (predicate2 ?type11 ?loc_from))
   :effect (and (not (predicate2 ?type11 ?loc_from)) (predicate2 ?type11 ?loc_to))
  )
)