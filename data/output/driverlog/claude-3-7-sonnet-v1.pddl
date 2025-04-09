(define (domain driverlog)
  (:requirements :strips :typing)
  (:types
    location - object
    driver truck obj - object)
  
  (:predicates
    (at ?x - object ?y - location)
    (in ?x - obj ?y - truck)
    (driving ?x - driver ?y - truck)
    (link ?x - location ?y - location)
    (path ?x - location ?y - location)
    (empty ?x - truck))
  
  (:action load-truck
    :parameters (?x - obj ?y - truck ?z - location)
    :precondition (and (at ?x ?z) (at ?y ?z))
    :effect (and (not (at ?x ?z)) (in ?x ?y)))
  
  (:action unload-truck
    :parameters (?x - obj ?y - truck ?z - location)
    :precondition (and (in ?x ?y) (at ?y ?z))
    :effect (and (not (in ?x ?y)) (at ?x ?z)))
  
  (:action board-truck
    :parameters (?x - driver ?y - truck ?z - location)
    :precondition (and (at ?x ?z) (at ?y ?z) (empty ?y))
    :effect (and (not (at ?x ?z)) (driving ?x ?y) (not (empty ?y))))
  
  (:action disembark-truck
    :parameters (?x - driver ?y - truck ?z - location)
    :precondition (and (driving ?x ?y) (at ?y ?z))
    :effect (and (not (driving ?x ?y)) (at ?x ?z) (empty ?y)))
  
  (:action drive-truck
    :parameters (?x - truck ?y - location ?z - location ?d - driver)
    :precondition (and (at ?x ?y) (driving ?d ?x) (link ?y ?z))
    :effect (and (not (at ?x ?y)) (at ?x ?z)))
  
  (:action walk
    :parameters (?x - driver ?y - location ?z - location)
    :precondition (and (at ?x ?y) (path ?y ?z))
    :effect (and (not (at ?x ?y)) (at ?x ?z))))