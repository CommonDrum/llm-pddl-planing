```pddl
(define (domain driverlog)
  (:requirements :strips :typing)
  (:types
    location - object
    driver - object
    truck - object
    package - object
  )
  (:predicates
    (at ?obj - (either driver truck package) ?loc - location)
    (in ?p - package ?t - truck)
    (driving ?d - driver ?t - truck)
    (path ?from - location ?to - location)
    (link ?from - location ?to - location)
    (empty ?t - truck)
    (available ?d - driver)
  )
  (:action board-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (at ?d ?loc) (at ?t ?loc) (available ?d) (empty ?t))
    :effect (and (driving ?d ?t) (not (empty ?t)) (not (available ?d)) (not (at ?d ?loc)))
  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?loc - location)
    :precondition (and (driving ?d ?t) (at ?t ?loc))
    :effect (and (available ?d) (empty ?t) (not (driving ?d ?t)) (at ?d ?loc)))
  (:action drive-truck
    :parameters (?t - truck ?from - location ?to - location ?d - driver)
    :precondition (and (driving ?d ?t) (at ?t ?from) (link ?from ?to))
    :effect (and (at ?t ?to) (not (at ?t ?from))))
  (:action walk
    :parameters (?d - driver ?from - location ?to - location)
    :precondition (and (available ?d) (at ?d ?from) (path ?from ?to))
    :effect (and (at ?d ?to) (not (at ?d ?from))))
  (:action load-truck
    :parameters (?p - package ?t - truck ?loc - location ?d - driver)
    :precondition (and (at ?p ?loc) (at ?t ?loc) (driving ?d ?t))
    :effect (and (in ?p ?t) (not (at ?p ?loc))))
  (:action unload-truck
    :parameters (?p - package ?t - truck ?loc - location ?d - driver)
    :precondition (and (in ?p ?t) (at ?t ?loc) (driving ?d ?t))
    :effect (and (at ?p ?loc) (not (in ?p ?t))))
)
```