(define (domain ferry)
  (:requirements :strips :typing :equality)
  (:types
    location - object
    car - object
  )
  (:predicates
    (location ?l - location)
    (car ?c - car)
    (at ?c - car ?l - location)
    (at-ferry ?l - location)
    (empty-ferry)
    (on ?c - car)
    (not-eq ?l1 - location ?l2 - location)
  )
  (:action sail
    :parameters (?from - location ?to - location)
    :precondition (and
      (at-ferry ?from)
      (not-eq ?from ?to)
    )
    :effect (and
      (not (at-ferry ?from))
      (at-ferry ?to)
    )
  )
  (:action board
    :parameters (?c - car ?l - location)
    :precondition (and
      (car ?c)
      (location ?l)
      (at ?c ?l)
      (at-ferry ?l)
      (empty-ferry)
    )
    :effect (and
      (not (at ?c ?l))
      (not (empty-ferry))
      (on ?c)
    )
  )
  (:action debark
    :parameters (?c - car ?l - location)
    :precondition (and
      (car ?c)
      (location ?l)
      (on ?c)
      (at-ferry ?l)
      (not (empty-ferry))
    )
    :effect (and
      (at ?c ?l)
      (empty-ferry)
      (not (on ?c))
    )
  )
)