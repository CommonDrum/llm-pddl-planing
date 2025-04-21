```pddl
(define (domain driverlog)
  (:requirements :strips :typing)

  (:types
    driver truck package location - object
  )

  (:predicates
    (at ?obj - (either driver truck package) ?loc - location)
    (in ?p - package ?t - truck)
    (driving ?d - driver ?t - truck)
    (link ?l1 - location ?l2 - location) ; Path for walking
    (path ?l1 - location ?l2 - location) ; Path for driving
  )

  (:action WALK
    :parameters (?d - driver ?l1 - location ?l2 - location)
    :precondition (and
      (at ?d ?l1)
      (link ?l1 ?l2)
    )
    :effect (and
      (not (at ?d ?l1))
      (at ?d ?l2)
    )
  )

  (:action BOARD-TRUCK
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and
      (at ?d ?l)
      (at ?t ?l)
    )
    :effect (and
      (driving ?d ?t)
      (not (at ?d ?l))
    )
  )

  (:action DISEMBARK-TRUCK
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and
      (driving ?d ?t)
      (at ?t ?l)
    )
    :effect (and
      (at ?d ?l)
      (not (driving ?d ?t))
    )
  )

  (:action DRIVE-TRUCK
    :parameters (?t - truck ?l1 - location ?l2 - location ?d - driver)
    :precondition (and
      (at ?t ?l1)
      (driving ?d ?t)
      (path ?l1 ?l2)
    )
    :effect (and
      (not (at ?t ?l1))
      (at ?t ?l2)
    )
  )

  (:action LOAD-TRUCK
    :parameters (?p - package ?t - truck ?l - location)
    :precondition (and
      (at ?p ?l)
      (at ?t ?l)
    )
    :effect (and
      (in ?p ?t)
      (not (at ?p ?l))
    )
  )

  (:action UNLOAD-TRUCK
    :parameters (?p - package ?t - truck ?l - location)
    :precondition (and
      (in ?p ?t)
      (at ?t ?l)
    )
    :effect (and
      (at ?p ?l)
      (not (in ?p ?t))
    )
  )
)
```