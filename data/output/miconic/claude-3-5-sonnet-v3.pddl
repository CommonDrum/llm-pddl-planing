(define (domain miconic)
  (:requirements :strips :typing)
  (:types passenger floor)
  (:predicates 
    (origin ?person - passenger ?floor - floor)
    (destin ?person - passenger ?floor - floor)
    (above ?floor1 - floor ?floor2 - floor)
    (passenger ?p - passenger)
    (floor ?f - floor)
    (boarded ?p - passenger)
    (lift-at ?f - floor)
  )

  (:action board
    :parameters (?f - floor ?p - passenger)
    :precondition (and 
      (lift-at ?f)
      (origin ?p ?f)
      (passenger ?p)
      (not (boarded ?p))
    )
    :effect (and
      (boarded ?p)
    )
  )

  (:action depart
    :parameters (?f - floor ?p - passenger)
    :precondition (and
      (lift-at ?f)
      (boarded ?p)
      (destin ?p ?f)
    )
    :effect (and
      (not (boarded ?p))
    )
  )

  (:action up
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and
      (lift-at ?f1)
      (above ?f1 ?f2)
    )
    :effect (and
      (lift-at ?f2)
      (not (lift-at ?f1))
    )
  )

  (:action down
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and
      (lift-at ?f1)
      (above ?f2 ?f1)
    )
    :effect (and
      (lift-at ?f2)
      (not (lift-at ?f1))
    )
  )
)