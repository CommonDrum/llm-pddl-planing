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
    :precondition (and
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
      (at ?d ?l)
      (at ?t ?l)
      (DRIVER ?d)
      (TRUCK ?t)
    )
    :effect (and
      (not (at ?d ?l))
    )
  )
  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and
      (at ?t ?l)
      (DRIVER ?d)
      (TRUCK ?t)
    )
    :effect (and
      (at ?d ?l)
    )
  )
  (:action drive-truck
    :parameters (?t - truck ?from - location ?to - location ?d - driver)
    :precondition (and
      (at ?t ?from)
      (link ?from ?to)
      (DRIVER ?d)
      (TRUCK ?t)
    )
    :effect (and
      (not (at ?t ?from))
      (at ?t ?to)
    )
  )
  (:action load-truck
    :parameters (?o - obj ?t - truck ?l - location)
    :precondition (and
      (at ?o ?l)
      (at ?t ?l)
      (OBJ ?o)
      (TRUCK ?t)
    )
    :effect (and
      (not (at ?o ?l))
      (not (empty ?t))
    )
  )
  (:action unload-truck
    :parameters (?o - obj ?t - truck ?l - location)
    :precondition (and
      (at ?t ?l)
      (OBJ ?o)
      (TRUCK ?t)
      (not (empty ?t))
    )
    :effect (and
      (at ?o ?l)
      (empty ?t)
    )
  )
)
```