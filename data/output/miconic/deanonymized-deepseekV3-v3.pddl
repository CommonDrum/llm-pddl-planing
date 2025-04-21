(define (domain miconic)
  (:requirements :strips :typing)
  (:types
    passenger - oobbjj
    floor - oobbjj
  )
  (:predicates
    (origin ?p - passenger ?f - floor)
    (floor ?f - floor)
    (passenger ?p - passenger)
    (destin ?p - passenger ?f - floor)
    (above ?f1 - floor ?f2 - floor)
    (lift-at ?f - floor)
  )
  (:action board
    :parameters (?f - floor ?p - passenger)
    :precondition (and (passenger ?p) (floor ?f))
    :effect (and (origin ?p ?f))
  )
  (:action depart
    :parameters (?f - floor ?p - passenger)
    :precondition (and (origin ?p ?f) (destin ?p ?f))
    :effect (and (not (origin ?p ?f)))
  )
  (:action up
    :parameters (?from - floor ?to - floor)
    :precondition (and (above ?from ?to))
    :effect (and (lift-at ?to) (not (lift-at ?from))))
  )
  (:action down
    :parameters (?from - floor ?to - floor)
    :precondition (and (above ?from ?to))
    :effect (and (lift-at ?to) (not (lift-at ?from))))
  )
)
