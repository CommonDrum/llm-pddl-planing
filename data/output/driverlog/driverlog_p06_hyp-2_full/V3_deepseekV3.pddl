```lisp
(define (domain driverlog)
  (:requirements :strips :typing)
  (:types
    driver truck package location path - object
  )
  (:predicates
    (at ?obj - (either driver package truck) ?loc - location)
    (DRIVER ?d - driver)
    (TRUCK ?t - truck)
    (OBJ ?p - package)
    (LOCATION ?l - location)
    (path ?from - location ?to - location)
    (link ?from - location ?to - location)
    (empty ?t - truck)
  )
  (:action board-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (at ?d ?loc) (at ?t ?loc) (DRIVER ?d) (TRUCK ?t))
    :effect (and (not (at ?d ?loc)) (at ?d ?t))
  )
  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (at ?d ?t) (at ?t ?loc) (DRIVER ?d) (TRUCK ?t))
    :effect (and (not (at ?d ?t)) (at ?d ?loc))
  )
  (:action drive-truck
    :parameters (?t - truck ?from - location ?to - location ?d - driver)
    :precondition (and (at ?t ?from) (at ?d ?t) (link ?from ?to) (TRUCK ?t) (DRIVER ?d))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  (:action walk
    :parameters (?d - driver ?from - location ?to - location)
    :precondition (and (at ?d ?from) (path ?from ?to) (DRIVER ?d))
    :effect (and (not (at ?d ?from)) (at ?d ?to))
  )
  (:action load-truck
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?p ?loc) (at ?t ?loc) (empty ?t) (OBJ ?p) (TRUCK ?t))
    :effect (and (not (at ?p ?loc)) (not (empty ?t)) (at ?p ?t))
  )
  (:action unload-truck
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?p ?t) (at ?t ?loc) (OBJ ?p) (TRUCK ?t))
    :effect (and (not (at ?p ?t)) (empty ?t) (at ?p ?loc))
  )
)
```