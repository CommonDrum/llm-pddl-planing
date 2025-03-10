```lisp
(define (domain driverlog)
  (:requirements :strips :typing)
  (:types
    driver truck package location path
  )
  (:predicates
    (at ?obj - (either driver package truck) ?loc - location)
    (DRIVER ?d - driver)
    (TRUCK ?t - truck)
    (OBJ ?p - package)
    (empty ?t - truck)
    (path ?from - location ?to - location)
    (link ?from - location ?to - location)
  )
  (:action walk
    :parameters (?d - driver ?from - location ?to - location)
    :precondition (and (at ?d ?from) (path ?from ?to))
    :effect (and (not (at ?d ?from)) (at ?d ?to))
  )
  (:action board-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (at ?d ?loc) (at ?t ?loc) (DRIVER ?d) (TRUCK ?t))
    :effect (and (not (at ?d ?loc)) (not (empty ?t))
  )
  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (at ?t ?loc) (not (empty ?t)) (DRIVER ?d) (TRUCK ?t))
    :effect (and (at ?d ?loc) (empty ?t))
  )
  (:action load-truck
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?p ?loc) (at ?t ?loc) (OBJ ?p) (TRUCK ?t) (empty ?t))
    :effect (and (not (at ?p ?loc)) (not (empty ?t)))
  )
  (:action unload-truck
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?t ?loc) (not (empty ?t)) (OBJ ?p) (TRUCK ?t))
    :effect (and (at ?p ?loc) (empty ?t))
  )
  (:action drive-truck
    :parameters (?t - truck ?from - location ?to - location ?d - driver)
    :precondition (and (at ?t ?from) (link ?from ?to) (not (empty ?t)) (DRIVER ?d) (TRUCK ?t))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
)
```