```lisp
(define (domain campus)
  (:requirements :strips :typing :action-costs)
  (:types location)
  (:predicates
    (at ?loc - location)
  )
  (:functions
    (total-cost)
  )
  (:action MOVE
    :parameters (?from - location ?to - location)
    :precondition (and (at ?from))
    :effect (and (not (at ?from)) (at ?to) (increase (total-cost) 1))
  )
)
```