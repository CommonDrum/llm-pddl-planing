```pddl
(define (domain ferry)
  (:requirements :strips :typing)

  (:types
    location car
  )

  (:predicates
    (at ?c - car ?l - location)          ; Car ?c is at location ?l
    (at-ferry ?l - location)             ; Ferry is at location ?l
    (on-ferry ?c - car)                  ; Car ?c is on the ferry
    (empty-ferry)                        ; Ferry is empty (no cars)
  )

  (:action sail
    :parameters (?from - location ?to - location)
    :precondition (and
      (at-ferry ?from)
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
      (not (empty-ferry))
      (on-ferry ?c)
    )
  )

  (:action debark
    :parameters (?c - car ?l - location)
    :precondition (and
      (on-ferry ?c)
      (at-ferry ?l)
    )
    :effect (and
      (not (on-ferry ?c))
      (empty-ferry)
      (at ?c ?l)
    )
  )
)
```