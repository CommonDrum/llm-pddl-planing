```pddl
(define (domain sokoban)
  (:requirements :strips :typing)
  (:types
    DIR BOX LOC
  )
  (:predicates
    (adjacent ?l1 ?l2 ?d - DIR)
    (at ?b - BOX ?l - LOC)
    (at-robot ?l - LOC)
    (clear ?l - LOC)
  )
  (:action move
    :parameters (?from ?to - LOC ?d - DIR)
    :precondition (and
                   (at-robot ?from)
                   (adjacent ?from ?to ?d)
                   (clear ?to)
                 )
    :effect (and
              (not (at-robot ?from))
              (at-robot ?to)
              (clear ?from)
              (not (clear ?to))
            )
  )
  (:action push
    :parameters (?robot ?from ?to - LOC ?d - DIR ?b - BOX)
    :precondition (and
                   (at-robot ?robot)
                   (adjacent ?robot ?from ?d)
                   (adjacent ?from ?to ?d)
                   (at ?b ?from)
                   (clear ?to)
                 )
    :effect (and
              (not (at-robot ?robot))
              (at-robot ?from)
              (not (at ?b ?from))
              (at ?b ?to)
              (clear ?robot)
              (not (clear ?to))
            )
  )
)
```