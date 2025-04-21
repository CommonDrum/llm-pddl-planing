(define (domain ferry)
  (:requirements :strips :typing :negative-preconditions)
  
  (:types
    location car
  )

  (:predicates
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
    :parameters (?car - car ?loc - location)
    :precondition (and
      (at ?car ?loc)
      (at-ferry ?loc)
      (empty-ferry)
    )
    :effect (and
      (not (at ?car ?loc))
      (not (empty-ferry))
      (on ?car)
    )
  )

  (:action debark
    :parameters (?car - car ?loc - location)
    :precondition (and
      (on ?car)
      (at-ferry ?loc)
    )
    :effect (and
      (at ?car ?loc)
      (not (on ?car))
      (empty-ferry)
    )
  )
)