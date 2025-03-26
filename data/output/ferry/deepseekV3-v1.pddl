```pddl
(define (domain ferry)
  (:requirements :strips :typing)
  (:types location car)
  (:predicates 
    (location ?l - location)
    (car ?c - car)
    (at ?c - car ?l - location)
    (at-ferry ?l - location)
    (empty-ferry)
    (not-eq ?l1 - location ?l2 - location)
  )
  (:action sail
    :parameters (?from - location ?to - location)
    :precondition (and (at-ferry ?from) (not-eq ?from ?to))
    :effect (and (at-ferry ?to) (not (at-ferry ?from))
  )
  (:action board
    :parameters (?c - car ?l - location)
    :precondition (and (at ?c ?l) (at-ferry ?l) (empty-ferry))
    :effect (and (not (at ?c ?l)) (not (empty-ferry)))
  )
  (:action debark
    :parameters (?c - car ?l - location)
    :precondition (and (not (at ?c ?l)) (at-ferry ?l) (not (empty-ferry)))
    :effect (and (at ?c ?l) (empty-ferry))
  )
)
```