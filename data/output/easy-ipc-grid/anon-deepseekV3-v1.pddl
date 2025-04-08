```pddl
(define (domain grid)
  (:requirements :strips :typing)
  (:types
    type1 type2 type3
  )
  (:predicates
    (predicate1-type2 ?x - type2)
    (predicate2 ?x - type1)
    (predicate5 ?x ?y - type1)
    (predicate7 ?x - type1)
    (predicate8 ?k - type3 ?p - type1)
    (predicate9 ?x - type1)
    (type3-type2 ?k - type3 ?s - type2)
  )
  (:action action1
    :parameters (?from - type1 ?to - type1 ?key - type3 ?shape - type2)
    :precondition (and (predicate5 ?from ?to) (predicate8 ?key ?from) (type3-type2 ?key ?shape))
    :effect (and (predicate7 ?to) (predicate1-type2 ?to ?shape) (not (predicate9 ?to)))
  )
  (:action action2
    :parameters (?from - type1 ?to - type1)
    :precondition (and (predicate5 ?from ?to) (predicate9 ?from))
    :effect (and (predicate2 ?to) (not (predicate2 ?from)))
  )
  (:action action3
    :parameters (?place - type1 ?key - type3)
    :precondition (and (predicate9 ?place) (predicate8 ?key ?place))
    :effect (and (predicate2 ?place))
  )
)
```