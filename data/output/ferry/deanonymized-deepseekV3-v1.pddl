```pddl
(define (domain ferry)
  (:requirements :strips :typing)
  (:types
    location - object
    car - object
  )
  (:predicates
    (not-eq ?l - location)
    (car ?c - car)
    (location)
    (at-ferry ?from - location ?to - location)
    (empty-ferry ?c - car ?l - location)
    (empty-ferry-ferry ?l - location)
  )
  (:action sail
    :parameters (?from - location ?to - location)
    :precondition (and (at-ferry ?from ?to) (empty-ferry-ferry ?from))
    :effect (and (not (empty-ferry-ferry ?from)) (empty-ferry-ferry ?to))
  )
  (:action board
    :parameters (?c - car ?l - location)
    :precondition (and (car ?c) (empty-ferry ?c ?l) (empty-ferry-ferry ?l))
    :effect (and (not (empty-ferry ?c ?l)) (location))
  )
  (:action debark
    :parameters (?c - car ?l - location)
    :precondition (and (car ?c) (location) (empty-ferry-ferry ?l))
    :effect (and (empty-ferry ?c ?l) (not (location)))
  )
)
```