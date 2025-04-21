```pddl
(define (domain miconic)
  (:requirements :strips :typing)
  (:types floor passenger)
  (:predicates
    (origin ?p - passenger ?f - floor)
    (destin ?p - passenger ?f - floor)
    (above ?f1 - floor ?f2 - floor)
    (lift-at ?f - floor)
    (boarded ?p - passenger)
    (served ?p - passenger)
    (waiting ?p - passenger) ; Corresponds to predicate3 in the problem
  )

  (:action move-up
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and (lift-at ?f1) (above ?f1 ?f2))
    :effect (and (not (lift-at ?f1)) (lift-at ?f2))
  )

  (:action move-down
    :parameters (?f1 - floor ?f2 - floor)
    :precondition (and (lift-at ?f1) (above ?f2 ?f1))
    :effect (and (not (lift-at ?f1)) (lift-at ?f2))
  )

  (:action board
    :parameters (?f - floor ?p - passenger)
    :precondition (and (lift-at ?f) (origin ?p ?f) (waiting ?p))
    :effect (and (not (waiting ?p)) (boarded ?p))
  )

  (:action depart
    :parameters (?f - floor ?p - passenger)
    :precondition (and (lift-at ?f) (destin ?p ?f) (boarded ?p))
    :effect (and (not (boarded ?p)) (served ?p))
  )
)
```