(define (domain zenotravel)
  (:requirements :strips :typing :fluents)
  (:types
    aircraft - oobbjj
    person - oobbjj
    city - oobbjj
    flevel - oobbjj
  )
  (:predicates
    (at ?obj - (either aircraft person) ?loc - city)
    (aircraft ?a - aircraft)
    (person ?p - person)
    (city ?c - city)
    (flevel ?f - flevel)
    (next ?f1 ?f2 - flevel)
    (fuellevel ?a - aircraft ?f - flevel)
    (in ?p - person ?a - aircraft)
  )
  (:action fly
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - flevel ?f2 - flevel)
    :precondition (and
      (at ?a ?from)
      (fuellevel ?a ?f1)
      (next ?f2 ?f1)
      (not (= ?from ?to))
    )
    :effect (and
      (not (at ?a ?from))
      (at ?a ?to)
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
      (not (= ?from ?to))
    )
    :effect (and
      (not (at ?a ?from))
      (at ?a ?to)
      (not (fuellevel ?a ?f1))
      (fuellevel ?a ?f3))
  )
  (:action board
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and
      (at ?p ?c)
      (at ?a ?c)
      (person ?p)
      (aircraft ?a))
    :effect (and
      (not (at ?p ?c))
      (in ?p ?a))
  )
  (:action debark
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and
      (in ?p ?a)
      (at ?a ?c)
      (person ?p)
      (aircraft ?a))
    :effect (and
      (not (in ?p ?a))
      (at ?p ?c))
  )
  (:action refuel
    :parameters (?a - aircraft ?c - city ?f1 - flevel ?f2 - flevel)
    :precondition (and
      (at ?a ?c)
      (fuellevel ?a ?f1)
      (next ?f2 ?f1))
    :effect (and
      (not (fuellevel ?a ?f1))
      (fuellevel ?a ?f2))
  )
)