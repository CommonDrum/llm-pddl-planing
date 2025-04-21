```pddl
(define (domain grid)
  (:requirements :strips :typing)
  (:types
    type1 - object
    type2 - object
    type3 - object
  )
  (:predicates
    (predicate1 ?x ?y - type1)
    (predicate4 ?k - type3 ?p - type1)
    (predicate4-robot ?p - type1)
    (predicate6 ?p - type1)
    (predicate8 ?p - type1)
    (lock-type2 ?p - type1 ?k - type2)
    (type3-type2 ?k - type3 ?s - type2)
    (has-key ?k - type3)
  )
  (:action action1
    :parameters (?from ?to - type1 ?key - type3 ?shape - type2)
    :precondition (and 
                    (predicate1 ?from ?to)
                    (predicate6 ?to)
                    (lock-type2 ?to ?shape)
                    (type3-type2 ?key ?shape)
                    (predicate4 ?key ?from)
                    (predicate4-robot ?from)
                  )
    :effect (and 
              (not (predicate4-robot ?from))
              (predicate4-robot ?to)
              (not (predicate6 ?to))
  )
  (:action action2
    :parameters (?from ?to - type1)
    :precondition (and 
                    (predicate1 ?from ?to)
                    (predicate8 ?to)
                    (predicate4-robot ?from)
                  )
    :effect (and 
              (not (predicate4-robot ?from))
              (predicate4-robot ?to))
  )
  (:action action3
    :parameters (?pos - type1 ?key - type3)
    :precondition (and 
                    (predicate4-robot ?pos)
                    (predicate4 ?key ?pos)
                  )
    :effect (and 
              (has-key ?key))
  )
)
```