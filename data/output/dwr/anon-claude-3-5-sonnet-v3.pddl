(define (domain domain_name)
  (:requirements :typing :equality)
  (:types
    type1 type2 type3 type4 type5 - object
  )

  (:predicates
    (prediobject10te1 ?x ?y - type1)
    (prediobject10te2 ?x - type2 ?y - type1)
    (prediobject10te3 ?x - type4 ?y - type1)
    (prediobject10te4 ?x - type3 ?y - type1)
    (prediobject10te5 ?x - type1)
    (prediobject10te7 ?x - type3)
    (prediobject10te9 ?x - type4)
    (prediobject10te10 ?x - type5 ?y - type2)
    (prediobject10te11 ?x - type5 ?y - type2)
    (prediobject10te12 ?x ?y - type5)
  )

  (:action action1
    :parameters (?obj1 - type3 ?from ?to - type1)
    :precondition (and
      (prediobject10te4 ?obj1 ?from)
      (prediobject10te1 ?from ?to)
    )
    :effect (and
      (not (prediobject10te4 ?obj1 ?from))
      (prediobject10te4 ?obj1 ?to)
    )
  )

  (:action action2
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type3 ?obj4 - type1)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj4)
      (prediobject10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action action3
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type3 ?obj4 - type1)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj4)
      (prediobject10te4 ?obj3 ?obj4)
    )
    :effect (and)
  )

  (:action action4
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type2 ?obj4 - type5 ?obj5 - type1)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj5)
      (prediobject10te10 ?obj2 ?obj3)
      (prediobject10te10 ?obj4 ?obj3)
      (prediobject10te12 ?obj2 ?obj4)
    )
    :effect (and)
  )

  (:action action5
    :parameters (?obj1 - type4 ?obj2 - type5 ?obj3 - type2 ?obj4 - type5 ?obj5 - type1)
    :precondition (and
      (prediobject10te3 ?obj1 ?obj5)
      (prediobject10te10 ?obj2 ?obj3)
      (prediobject10te11 ?obj4 ?obj3)
    )
    :effect (and)
  )
)