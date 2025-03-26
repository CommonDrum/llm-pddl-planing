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
    (at ?o - (or aircraft person) ?c - city)
    (fuellevel ?a - aircraft ?f - flevel)
    (next ?f1 ?f2 - flevel)
    (person ?p - person)
    (aircraft ?a - aircraft)
    (city ?c - city)
    (flevel ?f - flevel)
    (in ?p - person ?a - aircraft)
  )
  (:action fly
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - flevel ?f2 - flevel)
    :precondition (and
      (at ?a ?from)
      (fuellevel ?a ?f1)
      (next ?f2 ?f1)
    )
    :effect (and
      (not (at ?a ?from))
      (at ?a ?to)
      (not (fuellevel ?a ?f1))
      (fuellevel ?a ?f2)
    )
  )
  (:action board
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and
      (at ?p ?c)
      (at ?a ?c)
    )
    :effect (and
      (not (at ?p ?c))
      (in ?p ?a)
    )
  )
  (:action debark
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and
      (in ?p ?a)
      (at ?a ?c)
    )
    :effect (and
      (not (in ?p ?a))
      (at ?p ?c)
    )
  )
  (:action refuel
    :parameters (?a - aircraft ?c - city ?f1 - flevel ?f2 - flevel)
    :precondition (and
      (at ?a ?c)
      (fuellevel ?a ?f1)
      (next ?f1 ?f2)
    )
    :effect (and
      (not (fuellevel ?a ?f1))
      (fuellevel ?a ?f2)
    )
  )
  (:action zoom
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - flevel ?f2 - flevel ?f3 - flevel)
    :precondition (and
      (at ?a ?from)
      (fuellevel ?a ?f1)
      (next ?f2 ?f1)
      (next ?f3 ?f2)
    )
    :effect (and
      (not (at ?a ?from))
      (at ?a ?to)
      (not (fuellevel ?a ?f1))
      (fuellevel ?a ?f3)
    )
  )
)
```