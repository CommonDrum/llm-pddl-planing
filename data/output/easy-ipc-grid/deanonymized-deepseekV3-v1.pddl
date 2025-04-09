```pddl
(define (domain grid)
  (:requirements :strips :typing)
  (:types
    place shape key
  )
  (:predicates
    (conn-shape ?x - shape)
    (key-shape ?x - place)
    (at-robot ?x ?y - place)
    (carrying ?x - place)
    (open ?k - key ?p - place)
    (predicate9 ?x - place)
    (key-shape ?k - key ?s - shape)
  )
  (:action unlock
    :parameters (?from - place ?to - place ?key - key ?shape - shape)
    :precondition (and (at-robot ?from ?to) (open ?key ?from) (key-shape ?key ?shape))
    :effect (and (carrying ?to) (conn-shape ?to ?shape) (not (predicate9 ?to)))
  )
  (:action move
    :parameters (?from - place ?to - place)
    :precondition (and (at-robot ?from ?to) (predicate9 ?from))
    :effect (and (key-shape ?to) (not (key-shape ?from)))
  )
  (:action pickup
    :parameters (?place - place ?key - key)
    :precondition (and (predicate9 ?place) (open ?key ?place))
    :effect (and (key-shape ?place))
  )
)
```