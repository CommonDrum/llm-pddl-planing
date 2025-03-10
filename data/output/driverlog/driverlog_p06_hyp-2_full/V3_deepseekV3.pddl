```lisp
(define (domain driverlog)
  (:requirements :strips :typing)
  (:types
    driver truck package location - object
  )
  (:predicates
    (at ?obj - object ?loc - location)
    (DRIVER ?d - driver)
    (TRUCK ?t - truck)
    (OBJ ?p - package)
    (empty ?t - truck)
    (path ?from - location ?to - location)
    (link ?from - location ?to - location)
  )
  (:action board-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (at ?d ?loc) (at ?t ?loc) (DRIVER ?d) (TRUCK ?t))
    :effect (and (not (at ?d ?loc))
  )
  (:action drive-truck
    :parameters (?t - truck ?from - location ?to - location ?d - driver)
    :precondition (and (at ?t ?from) (at ?d ?from) (TRUCK ?t) (DRIVER ?d) (link ?from ?to))
    :effect (and (not (at ?t ?from)) (at ?t ?to))
  )
  (:action walk
    :parameters (?d - driver ?from - location ?to - location)
    :precondition (and (at ?d ?from) (DRIVER ?d) (path ?from ?to))
    :effect (and (not (at ?d ?from)) (at ?d ?to))
  )
  (:action load-truck
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?p ?loc) (at ?t ?loc) (OBJ ?p) (TRUCK ?t) (empty ?t))
    :effect (and (not (at ?p ?loc)) (not (empty ?t))
  )
  (:action unload-truck
    :parameters (?p - package ?t - truck ?loc - location)
    :precondition (and (at ?t ?loc) (OBJ ?p) (TRUCK ?t) (not (empty ?t)))
    :effect (and (at ?p ?loc)) (empty ?t)
  )
  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (at ?t ?loc) (DRIVER ?d) (TRUCK ?t))
    :effect (and (at ?d ?loc))
  )
)
```