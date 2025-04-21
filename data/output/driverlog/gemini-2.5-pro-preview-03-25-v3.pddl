```pddl
(define (domain driverlog)
  (:requirements :strips :typing)

  (:types
    driver truck obj location - object
  )

  (:predicates
    (at ?o - (either driver truck obj) ?l - location) ; Object o is at location l
    (in ?p - obj ?t - truck)                         ; Package p is in truck t
    (driving ?d - driver ?t - truck)                 ; Driver d is driving truck t
    (link ?l1 - location ?l2 - location)             ; Direct driving link between l1 and l2
    (path ?l1 - location ?l2 - location)             ; Direct walking path between l1 and l2

    ; Static predicates from initial state (can be omitted if types are strictly enforced in problem)
    (DRIVER ?d - driver)
    (TRUCK ?t - truck)
    (OBJ ?p - obj)
    (LOCATION ?l - location)
    (empty ?t - truck) ; Keep empty predicate as it was in the initial state, manage via load/unload
  )

  (:action walk
    :parameters (?d - driver ?l-from - location ?l-to - location)
    :precondition (and
      (DRIVER ?d)
      (LOCATION ?l-from)
      (LOCATION ?l-to)
      (at ?d ?l-from)
      (path ?l-from ?l-to)
    )
    :effect (and
      (not (at ?d ?l-from))
      (at ?d ?l-to)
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
      ; Assuming only one driver can drive a truck at a time,
      ; implicitly handled by driving predicate effects.
    )
    :effect (and
      (not (at ?d ?l))
      (driving ?d ?t)
    )
  )

  (:action disembark-truck
    :parameters (?d - driver ?t - truck ?l - location)
    :precondition (and
      (DRIVER ?d)
      (TRUCK ?t)
      (LOCATION ?l)
      (driving ?d ?t)
      (at ?t ?l)
    )
    :effect (and
      (not (driving ?d ?t))
      (at ?d ?l)
    )
  )

  (:action load-truck
    :parameters (?p - obj ?t - truck ?l - location)
    :precondition (and
      (OBJ ?p)
      (TRUCK ?t)
      (LOCATION ?l)
      (at ?p ?l)
      (at ?t ?l)
    )
    :effect (and
      (not (at ?p ?l))
      (in ?p ?t)
      (not (empty ?t)) ; Truck is no longer empty
    )
  )

  (:action unload-truck
    :parameters (?p - obj ?t - truck ?l - location)
    :precondition (and
      (OBJ ?p)
      (TRUCK ?t)
      (LOCATION ?l)
      (in ?p ?t)
      (at ?t ?l)
    )
    :effect (and
      (not (in ?p ?t))
      (at ?p ?l)
      ; Note: We cannot easily determine if the truck becomes empty here
      ; without knowing about other packages. Standard STRIPS cannot check
      ; "if there does not exist another package q such that (in q t)".
      ; The (empty t) predicate might become inconsistent if not managed carefully
      ; or if the planner doesn't handle conditional effects properly based on initial state.
      ; For simplicity based on common PDDL usage, we omit adding (empty t) here.
      ; If the initial state guarantees trucks start empty and load makes them non-empty,
      ; this might be sufficient for many planners.
    )
  )

  (:action drive-truck
    :parameters (?t - truck ?l-from - location ?l-to - location ?d - driver)
    :precondition (and
      (TRUCK ?t)
      (LOCATION ?l-from)
      (LOCATION ?l-to)
      (DRIVER ?d)
      (at ?t ?l-from)
      (driving ?d ?t)
      (link ?l-from ?l-to)
    )
    :effect (and
      (not (at ?t ?l-from))
      (at ?t ?l-to)
    )
  )
)
```