(define (domain domain_name)
  (:requirements :typing :equality)
  (:types
    location pile robot crane container - object
  )

  (:predicates
    (prediobject10te1 ?x ?y - location)
    (prediobject10te2 ?x - pile ?y - location)
    (prediobject10te3 ?x - crane ?y - location)
    (prediobject10te4 ?x - robot ?y - location)
    (prediobject10te5 ?x - location)
    (prediobject10te7 ?x - robot)
    (prediobject10te9 ?x - crane)
    (prediobject10te10 ?x - container ?y - pile)
    (prediobject10te11 ?x - container ?y - pile)
    (prediobject10te12 ?x ?y - container)
  )

  (:action move
    :parameters (?obj1 - robot ?from ?to - location)
    :precondition (and
      (prediobject10te4 ?obj1 ?from)
      (prediobject10te1 ?from ?to)
    )
    :effect (and
      (not (prediobject10te4 ?obj1 ?from))
      (prediobject10te4 ?obj1 ?to)
    )
  )

  (:action load
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - robot ?obj4 - location)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj4)
      (prediobject10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action unload
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - robot ?obj4 - location)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj4)
      (prediobject10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action take
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - pile ?obj4 - container ?obj5 - location)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj5)
      (prediobject10te10 ?obj2 ?obj3)
      (prediobject10te10 ?obj4 ?obj3)
      (prediobject10te12 ?obj2 ?obj4)
    )
    :effect (and)
  )

  (:action put
    :parameters (?obj1 - crane ?obj2 - container ?obj3 - pile ?obj4 - container ?obj5 - location)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj5)
      (prediobject10te10 ?obj2 ?obj3)
      (prediobject10te11 ?obj4 ?obj3)
    )
    :effect (and)
  )
)