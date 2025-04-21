(define (domain zenotravel)
  (:requirements :strips :typing)
  (:types
    aircraft - object
    person - object
    city - object
    fuellevel - object
  )
  (:predicates
    (at ?x - object ?y - object)
    (next ?x - object ?y - object)
    (aircraft ?x - object)
    (person ?x - object)
    (city ?x - object)
    (flevel ?x - object)
    (fuellevel ?x - object ?y - object)
    (at ?p - person ?c - city)
    (in ?p - person ?a - aircraft)
    (at-aircraft ?a - aircraft ?c - city)
    (fuel ?a - aircraft ?f - fuellevel)
  )
  (:action board
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (at ?a ?c) (aircraft ?a) (at ?p ?c))
    :effect (and (not (at ?p ?c)) (in ?p ?a))
  )
  (:action debark
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (at ?a ?c) (person ?a) (in ?p ?a))
    :effect (and (not (in ?p ?a)) (at ?p ?c))
  )
  (:action fly
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - fuellevel ?f2 - fuellevel)
    :precondition (and (at ?a ?to) (fuellevel ?a ?f1) (next ?from ?to) (at-aircraft ?a ?from))
    :effect (and (not (at-aircraft ?a ?from)) (at-aircraft ?a ?to) (not (fuellevel ?a ?f1)) (fuellevel ?a ?f2))
  )
  (:action zoom
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - fuellevel ?f2 - fuellevel ?f3 - fuellevel)
    :precondition (and (at ?a ?to) (fuellevel ?a ?f1) (next ?from ?to) (at-aircraft ?a ?from))
    :effect (and (not (at-aircraft ?a ?from)) (at-aircraft ?a ?to) (not (fuellevel ?a ?f1)) (fuellevel ?a ?f2) (fuellevel ?a ?f3))
  )
  (:action refuel
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - fuellevel ?f2 - fuellevel)
    :precondition (and (at ?a ?to) (fuellevel ?a ?f1) (next ?from ?to) (at-aircraft ?a ?from))
    :effect (and (not (at-aircraft ?a ?from)) (at-aircraft ?a ?to) (not (fuellevel ?a ?f1)) (fuellevel ?a ?f2))
  )
)
