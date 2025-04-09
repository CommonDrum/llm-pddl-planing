(define (domain ferry)
  (:requirements :strips :negative-preconditions)
  (:predicates
    (location ?l)
    (car ?c)
    (at ?c ?l)
    (at-ferry ?l)
    (on ?c)
    (empty-ferry)
    (not-eq ?l1 ?l2)
  )

  (:action sail
    :parameters (?from ?to)
    :precondition (and
      (location ?from)
      (location ?to)
      (at-ferry ?from)
      (not-eq ?from ?to)
    )
    :effect (and
      (not (at-ferry ?from))
      (at-ferry ?to)
    )
  )

  (:action board
    :parameters (?c ?l)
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
    :parameters (?c ?l)
    :precondition (and
      (car ?c)
      (location ?l)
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