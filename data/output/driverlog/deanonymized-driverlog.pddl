```pddl
(define (domain driverlog)
  (:requirements :strips :typing)
  (:types
    driver truck obj location - object
  )
  (:predicates
    (at ?x - (either driver truck obj) ?l - location)
    (DRIVER ?d - driver)
    (TRUCK ?t - truck)
    (OBJ ?o - obj)
    (empty ?t - truck)
    (path ?l1 - location ?l2 - location)
    (link ?l1 - location ?l2 - location)
  )
  (:action walk
    :parameters (?d - driver ?from - location ?to - location)
    :precondition (and (at ?d ?from) (path ?from ?to))
    :effect (and (not (at ?d ?from)) (at ?d ?to))
  )
  (:action board-truck
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and (at ?d ?l) (at ?t ?l) (DRIVER ?d) (TRUCK ?t))
    :effect (and (not (at ?d ?l))
  )
  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and (DRIVER ?d) (TRUCK ?t) (at ?t ?l))
    :effect (and (at ?d ?l))
  )
  (:action drive-truck
    :parameters (?t - truck ?from - location ?to - location ?d - driver)
    :precondition (and (at ?t ?from) (link ?from ?to) (DRIVER ?d) (TRUCK ?t))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  (:action load-truck
    :parameters (?p - obj ?t - truck ?l - location)
    :precondition (and (at ?p ?l) (at ?t ?l) (OBJ ?p) (TRUCK ?t))
    :effect (and (not (at ?p ?l)) (not (empty ?t)))
  )
  (:action unload-truck
    :parameters (?p - obj ?t - truck ?l - location)
    :precondition (and (OBJ ?p) (TRUCK ?t) (at ?t ?l) (not (empty ?t)))
    :effect (and (at ?p ?l) (empty ?t))
  )
)
```