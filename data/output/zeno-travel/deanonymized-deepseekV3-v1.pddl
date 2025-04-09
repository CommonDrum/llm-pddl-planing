```pddl
(define (domain zenotravel)
  (:requirements :strips :typing)
  (:types
    aircraft - object
    person - object
    city - object
    flevel - object
  )
  (:predicates
    (at ?p - person)
    (in ?a - aircraft)
    (next ?f1 - flevel ?f2 - flevel)
    (aircraft ?o - (either person aircraft) ?c - city)
    (person ?f - flevel)
    (flevel ?a - aircraft ?f - flevel)
    (fuellevel ?c - city)
  )
  (:action board
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (at ?p) (in ?a) (aircraft ?a ?c) (aircraft ?p ?c))
    :effect (and (not (aircraft ?p ?c)) (not (at ?p)))
  )
  (:action debark
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (aircraft ?a ?c) (not (at ?p))))
    :effect (and (aircraft ?p ?c) (at ?p))
  )
  (:action fly
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - flevel ?f2 - flevel)
    :precondition (and (aircraft ?a ?from) (flevel ?a ?f1) (next ?f2 ?f1))
    :effect (and (not (aircraft ?a ?from)) (aircraft ?a ?to) (not (flevel ?a ?f1)) (flevel ?a ?f2))
  )
  (:action zoom
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - flevel ?f2 - flevel ?f3 - flevel)
    :precondition (and (aircraft ?a ?from) (flevel ?a ?f1) (next ?f2 ?f1) (next ?f3 ?f2))
    :effect (and (not (aircraft ?a ?from)) (aircraft ?a ?to) (not (flevel ?a ?f1)) (flevel ?a ?f3))
  )
  (:action refuel
    :parameters (?a - aircraft ?c - city ?f1 - flevel ?f2 - flevel)
    :precondition (and (aircraft ?a ?c) (flevel ?a ?f1) (next ?f2 ?f1))
    :effect (and (not (flevel ?a ?f1)) (flevel ?a ?f2))
  )
)
```