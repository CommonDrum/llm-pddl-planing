Here is the PDDL domain code based on the analysis:

```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    type1 - object
    type2 - object
    type3 - object
  )
  (:predicates
    (predicate1 ?x ?y - type1)
    (predicate4-robot ?x - type1)
    (predicate8 ?x - type1)
    (predicate6 ?x - type1)
    (lock-type2 ?x - type1 ?y - type2)
    (predicate4 ?x - type3 ?y - type1)
    (type3-type2 ?x - type3 ?y - type2)
  )
  (:action action1
    :parameters (?from ?to - type1 ?key - type3 ?shape - type2)
    :precondition (and
      (predicate1 ?from ?to)
      (predicate6 ?to)
      (lock-type2 ?to ?shape)
      (predicate4 ?key ?from)
      (type3-type2 ?key ?shape)
    )
    :effect (and
      (not (predicate6 ?to))
      (predicate8 ?to)
    )
  )
  (:action action2
    :parameters (?from ?to - type1)
    :precondition (and
      (predicate1 ?from ?to)
      (predicate8 ?to)
    )
    :effect (and
      (not (predicate4-robot ?from))
      (predicate4-robot ?to)
    )
  )
  (:action action3
    :parameters (?pos - type1 ?key - type3)
    :precondition (and
      (predicate4-robot ?pos)
      (predicate4 ?key ?pos)
    )
    :effect (and
      (not (predicate4 ?key ?pos))
    )
  )
)
```