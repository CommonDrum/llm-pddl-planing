(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    location pile robot crane container
  )
  (:predicates
    (adjacent ?x - location ?y - location)
    (attached ?x - pile ?y - location)
    (belong ?x - crane ?y - location)
    (in ?x - container ?y - pile)
    (on ?x - container ?y - container)
    (top ?x - container ?y - pile)
    (at ?x - robot ?y - location)
    (unloaded ?x - robot)
    (occupied ?x - location)
    (empty ?x - crane)
  )
  (:action move
    :parameters (?x - robot ?from - location ?to - location)
    :precondition (and
      (at ?x ?from)
      (unloaded ?x)
      (occupied ?from)
    )
    :effect (and
      (not (at ?x ?from))
      (at ?x ?to)
    )
  )
  (:action load
    :parameters (?x - crane ?y - container ?z - robot ?w - location)
    :precondition (and
      (belong ?x ?w)
      (in ?y ?y2)
      (on ?y ?y3)
      (at ?z ?w)
      (unloaded ?z)
      (occupied ?w)
    )
    :effect (and
      (empty ?x)
    )
  )
  (:action unload
    :parameters (?x - crane ?y - container ?z - robot ?w - location)
    :precondition (and
      (belong ?x ?w)
      (in ?y ?y2)
      (on ?y ?y3)
      (at ?z ?w)
      (unloaded ?z)
      (occupied ?w)
    )
    :effect (and
      (empty ?x)
    )
  )
  (:action take
    :parameters (?x - crane ?y - container ?z - pile ?w - container ?v - location)
    :precondition (and
      (belong ?x ?v)
      (in ?y ?z)
      (on ?y ?w)
      (top ?y ?z)
      (occupied ?v)
    )
    :effect (and
      (not (in ?y ?z))
      (in ?y ?z2)
      (not (on ?y ?w))
      (on ?y ?w2)
    )
  )
  (:action put
    :parameters (?x - crane ?y - container ?z - pile ?w - container ?v - location)
    :precondition (and
      (belong ?x ?v)
      (in ?y ?z)
      (on ?y ?w)
      (top ?y ?z)
      (occupied ?v)
    )
    :effect (and
      (not (in ?y ?z))
      (in ?y ?z2)
      (not (on ?y ?w))
      (on ?y ?w2)
    )
  )
)
