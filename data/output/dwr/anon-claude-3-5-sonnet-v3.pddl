(define (domain dwr)
  (:requirements :typing :equality)
  (:types
    type1 type2 type3 type4 type5 - oobbjj
  )

  (:predicates
    (predioobbjj10te1 ?x ?y - type1)
    (predioobbjj10te2 ?x - type2 ?y - type1)
    (predioobbjj10te3 ?x - type4 ?y - type1)
    (predioobbjj10te4 ?x - type3 ?y - type1)
    (predioobbjj10te5 ?x - type1)
    (predioobbjj10te7 ?x - type3)
    (predioobbjj10te9 ?x - type4)
    (predioobbjj10te10 ?x - type5 ?y - type2)
    (predioobbjj10te11 ?x - type5 ?y - type2)
    (predioobbjj10te12 ?x ?y - type5)
  )

  (:action action1
    :parameters (?obj1 - type3 ?from ?to - type1)
    :precondition (and
      (predioobbjj10te4 ?obj1 ?from)
      (predioobbjj10te1 ?from ?to)
    )
    :effect (and
      (not (predioobbjj10te4 ?obj1 ?from))
      (predioobbjj10te4 ?obj1 ?to)
    )
  )

  (:action action2
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type3 ?obj4 - type1)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj4)
      (predioobbjj10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action action3
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type3 ?obj4 - type1)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj4)
      (predioobbjj10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action action4
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type2 ?obj4 - type5 ?obj5 - type1)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj5)
      (predioobbjj10te10 ?obj2 ?obj3)
      (predioobbjj10te2 ?obj3 ?obj5)
    )
    :effect (and)
  )

  (:action action5
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type2 ?obj4 - type5 ?obj5 - type1)
    :precondition (and
      (predioobbjj10te3 ?obj1 ?obj5)
      (predioobbjj10te10 ?obj2 ?obj3)
      (predioobbjj10te2 ?obj3 ?obj5)
    )
    :effect (and)
  )
)