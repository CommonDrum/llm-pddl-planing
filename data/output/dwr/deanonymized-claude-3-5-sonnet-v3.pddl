(define (domain dwr)
  (:requirements :typing :equality)
  (:types
    location pile robot crane container - oobbjj
  )

  (:predicates
    (predioobbjj10te1 ?x ?y - location)
    (predioobbjj10te2 ?x - pile ?y - location)
    (predioobbjj10te3 ?x - crane ?y - location)
    (predioobbjj10te4 ?x - robot ?y - location)
    (predioobbjj10te5 ?x - location)
    (predioobbjj10te7 ?x - robot)
    (predioobbjj10te9 ?x - crane)
    (predioobbjj10te10 ?x - container ?y - pile)
    (predioobbjj10te11 ?x - container ?y - pile)
    (predioobbjj10te12 ?x ?y - container)
  )

  (:action move
    :parameters (?obj1 - robot ?from ?to - location)
    :precondition (and
      (predioobbjj10te4 ?obj1 ?from)
      (predioobbjj10te1 ?from ?to)
    )
    :effect (and
      (not (predioobbjj10te4 ?obj1 ?from))
      (predioobbjj10te4 ?obj1 ?to)
    )
  )

  (:action load
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - robot ?obj4 - location)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj4)
      (predioobbjj10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action unload
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - robot ?obj4 - location)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj4)
      (predioobbjj10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action take
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - pile ?obj4 - container ?obj5 - location)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj5)
      (predioobbjj10te10 ?obj2 ?obj3)
      (predioobbjj10te2 ?obj3 ?obj5)
    )
    :effect (and)
  )

  (:action put
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - pile ?obj4 - container ?obj5 - location)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj5)
      (predioobbjj10te10 ?obj2 ?obj3)
      (predioobbjj10te2 ?obj3 ?obj5)
    )
    :effect (and)
  )
)