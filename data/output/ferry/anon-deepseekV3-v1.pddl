```pddl
(define (domain ferry)
  (:requirements :strips :typing)
  (:types
    location - object
    car - object
  )
  (:predicates
    (predicate1 ?l - location)
    (predicate2 ?c - car)
    (predicate3)
    (predicate4 ?from - location ?to - location)
    (predicate6 ?c - car ?l - location)
    (predicate6-ferry ?l - location)
  )
  (:action action1
    :parameters (?from - location ?to - location)
    :precondition (and (predicate4 ?from ?to) (predicate6-ferry ?from))
    :effect (and (not (predicate6-ferry ?from)) (predicate6-ferry ?to))
  )
  (:action action2
    :parameters (?c - car ?l - location)
    :precondition (and (predicate2 ?c) (predicate6 ?c ?l) (predicate6-ferry ?l))
    :effect (and (not (predicate6 ?c ?l)) (predicate3))
  )
  (:action action3
    :parameters (?c - car ?l - location)
    :precondition (and (predicate2 ?c) (predicate3) (predicate6-ferry ?l))
    :effect (and (predicate6 ?c ?l) (not (predicate3)))
  )
)
```