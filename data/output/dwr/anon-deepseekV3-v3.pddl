```pddl
(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    type1 type2 type3 type4 type5
  )
  (:predicates
    (predicate1 ?x - type1 ?y - type1)
    (predicate2 ?x - type2 ?y - type1)
    (predicate3 ?x - type4 ?y - type1)
    (predicate10 ?x - type5 ?y - type2)
    (predicate12 ?x - type5 ?y - type5)
    (predicate11 ?x - type5 ?y - type2)
    (predicate4 ?x - type3 ?y - type1)
    (predicate7 ?x - type3)
    (predicate5 ?x - type1)
    (predicate9 ?x - type4)
  )
  (:action action1
    :parameters (?x - type3 ?from - type1 ?to - type1)
    :precondition (and
      (predicate4 ?x ?from)
      (predicate7 ?x)
      (predicate5 ?from)
    )
    :effect (and
      (not (predicate4 ?x ?from))
      (predicate4 ?x ?to)
  )
  (:action action2
    :parameters (?x - type4 ?y - type5 ?z - type3 ?w - type1)
    :precondition (and
      (predicate3 ?x ?w)
      (predicate10 ?y ?y2)
      (predicate12 ?y ?y3)
      (predicate4 ?z ?w)
      (predicate7 ?z)
      (predicate5 ?w)
    )
    :effect (and
      (predicate9 ?x)
    )
  )
  (:action action3
    :parameters (?x - type4 ?y - type5 ?z - type3 ?w - type1)
    :precondition (and
      (predicate3 ?x ?w)
      (predicate10 ?y ?y2)
      (predicate12 ?y ?y3)
      (predicate4 ?z ?w)
      (predicate7 ?z)
      (predicate5 ?w)
    )
    :effect (and
      (predicate9 ?x)
    )
  )
  (:action action4
    :parameters (?x - type4 ?y - type5 ?z - type2 ?w - type5 ?v - type1)
    :precondition (and
      (predicate3 ?x ?v)
      (predicate10 ?y ?z)
      (predicate12 ?y ?w)
      (predicate11 ?y ?z)
      (predicate5 ?v)
    )
    :effect (and
      (not (predicate10 ?y ?z))
      (predicate10 ?y ?z2)
      (not (predicate12 ?y ?w))
      (predicate12 ?y ?w2)
    )
  )
  (:action action5
    :parameters (?x - type4 ?y - type5 ?z - type2 ?w - type5 ?v - type1)
    :precondition (and
      (predicate3 ?x ?v)
      (predicate10 ?y ?z)
      (predicate12 ?y ?w)
      (predicate11 ?y ?z)
      (predicate5 ?v)
    )
    :effect (and
      (not (predicate10 ?y ?z))
      (predicate10 ?y ?z2)
      (not (predicate12 ?y ?w))
      (predicate12 ?y ?w2)
    )
  )
)
```