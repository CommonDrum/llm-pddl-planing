```pddl
(define (domain ferry)
  (:requirements :strips :typing)

  (:types
    location cargo - object
  )

  (:predicates
    (connected ?l1 - location ?l2 - location) ; Indicates two locations are connected
    (at ?c - cargo ?l - location)           ; Indicates cargo ?c is at location ?l
    (ferry-at ?l - location)                ; Indicates the ferry is at location ?l
    (on-ferry ?c - cargo)                   ; Indicates cargo ?c is on the ferry
    ; empty-ferry was present in the initial state but didn't change or seem relevant in actions.
    ; If needed, it could be added as a static predicate: (static-pred)
  )

  (:action move-ferry
    :parameters (?from - location ?to - location)
    :precondition (and
      (ferry-at ?from)
      (connected ?from ?to)
    )
    :effect (and
      (not (ferry-at ?from))
      (ferry-at ?to)
    )
  )

  (:action load-cargo
    :parameters (?c - cargo ?l - location)
    :precondition (and
      (ferry-at ?l)
      (at ?c ?l)
    )
    :effect (and
      (not (at ?c ?l))
      (on-ferry ?c)
    )
  )

  (:action unload-cargo
    :parameters (?c - cargo ?l - location)
    :precondition (and
      (ferry-at ?l)
      (on-ferry ?c)
    )
    :effect (and
      (not (on-ferry ?c))
      (at ?c ?l)
    )
  )
)
```