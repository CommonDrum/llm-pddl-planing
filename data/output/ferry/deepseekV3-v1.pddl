```pddl
(define (domain ferry)
  (:requirements :strips :typing)
  (:types location car)
  (:predicates 
    (location ?l - location)
    (car ?c - car)
    (not-eq ?l1 - location ?l2 - location)
    (empty-ferry)
    (at ?c - car ?l - location)
    (at-ferry ?l - location)
  )
  (:action sail
    :parameters (?from - location ?to - location)
    :precondition (and (at-ferry ?from) (not-eq ?from ?to))
    :effect (and (not (at-ferry ?from)) (at-ferry ?to))
  )
  (:action board
    :parameters (?c - car ?l - location)
    :precondition (and (at ?c ?l) (at-ferry ?l) (empty-ferry))
    :effect (and (not (at ?c ?l)) (not (empty-ferry)))
  )
  (:action debark
    :parameters (?c - car ?l - location)
    :precondition (and (not (empty-ferry)) (at-ferry ?l))
    :effect (and (at ?c ?l) (empty-ferry)))
  )
)
```