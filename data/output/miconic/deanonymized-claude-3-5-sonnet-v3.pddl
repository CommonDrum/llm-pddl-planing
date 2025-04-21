(define (domain miconic)
  (:requirements :strips :typing)
  (:types passenger floor)
  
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
    :precondition (and
      (floor ?f)
      (passenger ?p)
      (origin ?p ?f)
    )
    :effect (and)
  )

  (:action depart
    :parameters (?f - floor ?p - passenger)
    :precondition (and
      (floor ?f)
      (passenger ?p)
      (destin ?p ?f)
    )
    :effect (and)
  )

  (:action up
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and
      (floor ?f1)
      (floor ?f2)
      (above ?f1 ?f2)
    )
    :effect (and)
  )

  (:action down
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and
      (floor ?f1)
      (floor ?f2)
    )
    :effect (and)
  )
)