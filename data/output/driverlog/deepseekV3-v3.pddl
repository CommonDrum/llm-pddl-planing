(define (domain driverlog)
  (:requirements :strips :typing)
  (:types
    driver - agent
    truck - vehicle
    package - oobbjj
    location - place
    agent - oobbjj
    vehicle - oobbjj
    oobbjj - thing
    place - thing
    thing
  )
  (:predicates
    (DRIVER ?d - driver)
    (TRUCK ?t - truck)
    (OBJ ?p - package)
    (LOCATION ?l - location)
    (at ?x - thing ?l - location)
    (empty ?t - truck)
    (path ?from - location ?to - location)
    (link ?from - location ?to - location)
    (in ?p - package ?t - truck)
    (on ?p - package ?t - truck)
  )
  (:action walk
    :parameters (?d - driver ?from - location ?to - location)
    :precondition (and
      (DRIVER ?d)
      (LOCATION ?from)
      (LOCATION ?to)
      (at ?d ?from)
      (path ?from ?to)
    )
    :effect (and
      (not (at ?d ?from))
      (at ?d ?to)
    )
  )
  (:action board-truck
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and
      (DRIVER ?d)
      (TRUCK ?t)
      (LOCATION ?l)
      (at ?d ?l)
      (at ?t ?l)
    )
    :effect (and
      (not (at ?d ?l))
      (in ?d ?t)
    )
  )
  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and
      (DRIVER ?d)
      (TRUCK ?t)
      (LOCATION ?l)
      (in ?d ?t)
      (at ?t ?l)
    )
    :effect (and
      (not (in ?d ?t))
      (at ?d ?l)
    )
  )
  (:action drive-truck
    :parameters (?t - truck ?from - location ?to - location ?d - driver)
    :precondition (and
      (TRUCK ?t)
      (LOCATION ?from)
      (LOCATION ?to)
      (DRIVER ?d)
      (at ?t ?from)
      (in ?d ?t)
      (link ?from ?to)
    )
    :effect (and
      (not (at ?t ?from))
      (at ?t ?to)
    )
  )
  (:action load-truck
    :parameters (?p - package ?t - truck ?l - location)
    :precondition (and
      (OBJ ?p)
      (TRUCK ?t)
      (LOCATION ?l)
      (at ?p ?l)
      (at ?t ?l)
      (empty ?t)
    )
    :effect (and
      (not (at ?p ?l))
      (not (empty ?t))
      (on ?p ?t)
    )
  )
  (:action unload-truck
    :parameters (?p - package ?t - truck ?l - location)
    :precondition (and
      (OBJ ?p)
      (TRUCK ?t)
      (LOCATION ?l)
      (on ?p ?t)
      (at ?t ?l)
    )
    :effect (and
      (not (on ?p ?t))
      (at ?p ?l)
      (empty ?t)
    )
  )
)