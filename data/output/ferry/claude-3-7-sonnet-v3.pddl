(define (domain ferry)
  (:requirements :strips :typing :negative-preconditions)
  
  (:types
    location car
  )
  
  (:predicates
    (at ?c - car ?l - location)
    (at-ferry ?l - location)
    (on ?c - car)
    (empty-ferry)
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
      (at ?c ?l)
      (at-ferry ?l)
      (empty-ferry)
    )
    :effect (and
      (not (at ?c ?l))
      (on ?c)
      (not (empty-ferry))
    )
  )
  
  (:action debark
    :parameters (?c - car ?l - location)
    :precondition (and
      (on ?c)
      (at-ferry ?l)
    )
    :effect (and
      (not (on ?c))
      (at ?c ?l)
      (empty-ferry)
    )
  )
)