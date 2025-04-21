(define (domain miconic)
  (:requirements :strips :typing)
  (:types
    passenger
    floor
  )
  (:predicates
    (passenger ?p - passenger)
    (floor ?f - floor)
    (above ?f1 - floor ?f2 - floor)
    (origin ?p - passenger ?f - floor)
    (destin ?p - passenger ?f - floor)
    (lift-at ?f - floor)
    (boarded ?p - passenger)
  )
  (:action up
    :parameters (?from - floor ?to - floor)
    :precondition (and (lift-at ?from) (above ?from ?to))
    :effect (and (not (lift-at ?from)) (lift-at ?to))
  )
  (:action down
    :parameters (?from - floor ?to - floor)
    :precondition (and (lift-at ?from) (above ?to ?from))
    :effect (and (not (lift-at ?from)) (lift-at ?to))
  )
  (:action board
    :parameters (?p - passenger ?f - floor)
    :precondition (and (passenger ?p) (lift-at ?f) (origin ?p ?f) (not (boarded ?p)))
    :effect (and (boarded ?p) (not (origin ?p ?f)))
  )
  (:action depart
    :parameters (?p - passenger ?f - floor)
    :precondition (and (passenger ?p) (lift-at ?f) (destin ?p ?f) (boarded ?p))
    :effect (and (not (boarded ?p)) (not (destin ?p ?f)))
  )
)