(define (domain logistics)
  (:requirements :strips :typing)
  (:types
    package vehicle location city airport - object
    truck airplane - vehicle)
  
  (:predicates
    (at ?obj - object ?loc - location)
    (in-city ?loc - location ?city - city)
    (in ?pkg - package ?veh - vehicle))
  
  (:action LOAD-TRUCK
    :parameters (?pkg - package ?truck - truck ?loc - location)
    :precondition (and (at ?truck ?loc) (at ?pkg ?loc))
    :effect (and (not (at ?pkg ?loc)) (in ?pkg ?truck)))
  
  (:action LOAD-AIRPLANE
    :parameters (?pkg - package ?airplane - airplane ?loc - location)
    :precondition (and (at ?pkg ?loc) (at ?airplane ?loc))
    :effect (and (not (at ?pkg ?loc)) (in ?pkg ?airplane)))
  
  (:action UNLOAD-TRUCK
    :parameters (?pkg - package ?truck - truck ?loc - location)
    :precondition (and (at ?truck ?loc) (in ?pkg ?truck))
    :effect (and (not (in ?pkg ?truck)) (at ?pkg ?loc)))
  
  (:action UNLOAD-AIRPLANE
    :parameters (?pkg - package ?airplane - airplane ?loc - location)
    :precondition (and (at ?airplane ?loc) (in ?pkg ?airplane))
    :effect (and (not (in ?pkg ?airplane)) (at ?pkg ?loc)))
  
  (:action DRIVE-TRUCK
    :parameters (?truck - truck ?loc-from - location ?loc-to - location ?city - city)
    :precondition (and (at ?truck ?loc-from) (in-city ?loc-from ?city) (in-city ?loc-to ?city))
    :effect (and (not (at ?truck ?loc-from)) (at ?truck ?loc-to)))
  
  (:action FLY-AIRPLANE
    :parameters (?airplane - airplane ?loc-from - location ?loc-to - location)
    :precondition (at ?airplane ?loc-from)
    :effect (and (not (at ?airplane ?loc-from)) (at ?airplane ?loc-to)))
)