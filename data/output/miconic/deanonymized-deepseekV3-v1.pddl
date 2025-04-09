```pddl
(define (domain miconic)
  (:requirements :strips :typing)
  (:types passenger floor)
  (:predicates 
    (passenger ?p - passenger ?f - floor)
    (destin ?f - floor)
    (above ?f1 - floor ?f2 - floor)
    (boarded-at ?f - floor)
    (served ?p - passenger)
    (predicate9 ?p - passenger ?f - floor)
  )
  (:action board
    :parameters (?f - floor ?p - passenger)
    :precondition (and (boarded-at ?f) (served ?p) (passenger ?p ?f))
    :effect (and (not (boarded-at ?f)) (predicate9 ?p ?f))
  (:action depart
    :parameters (?f - floor ?p - passenger)
    :precondition (and (boarded-at ?f) (served ?p) (predicate9 ?p ?f))
    :effect (and (not (predicate9 ?p ?f)) (passenger ?p ?f)))
  (:action up
    :parameters (?from - floor ?to - floor)
    :precondition (and (boarded-at ?from) (above ?from ?to))
    :effect (and (not (boarded-at ?from)) (boarded-at ?to)))
  (:action down
    :parameters (?from - floor ?to - floor)
    :precondition (and (boarded-at ?from) (above ?to ?from))
    :effect (and (not (boarded-at ?from)) (boarded-at ?to)))
)
```