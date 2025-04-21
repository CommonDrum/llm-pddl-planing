```pddl
(define (domain miconic)
  (:requirements :typing)

  (:types
    floor passenger - object
  )

  (:predicates
    ; Static predicates
    (above ?f1 - floor ?f2 - floor)   ; Floor ?f1 is above floor ?f2
    (origin ?p - passenger ?f - floor) ; Passenger ?p originates from floor ?f
    (destin ?p - passenger ?f - floor) ; Passenger ?p wants to go to floor ?f

    ; Dynamic predicates
    (lift-at ?f - floor)        ; The lift is currently at floor ?f
    (in-lift ?p - passenger)    ; Passenger ?p is currently in the lift
    (served ?p - passenger)     ; Passenger ?p has reached their destination
  )

  (:action up
    :parameters (?from - floor ?to - floor)
    :precondition (and
      (lift-at ?from)
      (above ?to ?from) ; ?to must be strictly above ?from
    )
    :effect (and
      (not (lift-at ?from))
      (lift-at ?to)
    )
  )

  (:action down
    :parameters (?from - floor ?to - floor)
    :precondition (and
      (lift-at ?from)
      (above ?from ?to) ; ?from must be strictly above ?to
    )
    :effect (and
      (not (lift-at ?from))
      (lift-at ?to)
    )
  )

  (:action board
    :parameters (?f - floor ?p - passenger)
    :precondition (and
      (lift-at ?f)    ; Lift must be at the floor
      (origin ?p ?f)  ; Passenger must be at their origin floor
                      ; Implicitly, passenger is not already in lift because origin is true
    )
    :effect (and
      (not (origin ?p ?f)) ; Passenger is no longer waiting at origin
      (in-lift ?p)         ; Passenger is now in the lift
    )
  )

  (:action depart
    :parameters (?f - floor ?p - passenger)
    :precondition (and
      (lift-at ?f)    ; Lift must be at the floor
      (in-lift ?p)    ; Passenger must be in the lift
      (destin ?p ?f)  ; Lift must be at the passenger's destination floor
    )
    :effect (and
      (not (in-lift ?p)) ; Passenger is no longer in the lift
      (served ?p)        ; Passenger has been served
    )
  )
)
```