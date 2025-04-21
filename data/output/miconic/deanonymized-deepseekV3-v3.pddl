```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    p - object
    f - object
  )
  (:predicates
    (origin ?p - p ?f - f)
    (floor ?f - f)
    (passenger ?p - p)
    (destin ?p - p ?f - f)
    (above ?f1 - f ?f2 - f)
    (lift-at ?f - f)
  )
  (:action board
    :parameters (?f - f ?p - p)
    :precondition (and (floor ?f) (passenger ?p))
    :effect (and (origin ?p ?f))
  (:action depart
    :parameters (?f - f ?p - p)
    :precondition (and (origin ?p ?f) (floor ?f) (passenger ?p))
    :effect (and (not (origin ?p ?f)) (destin ?p ?f))
  )
  (:action up
    :parameters (?f1 - f ?f2 - f)
    :precondition (and (floor ?f1) (floor ?f2) (above ?f1 ?f2))
    :effect (and (not (floor ?f1)) (floor ?f2))
  )
  (:action down
    :parameters (?f1 - f ?f2 - f)
    :precondition (and (floor ?f1) (floor ?f2) (above ?f1 ?f2))
    :effect (and (not (floor ?f1)) (floor ?f2))
  )
)
```