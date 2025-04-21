```pddl
(define (domain zenotravel)
  (:requirements :strips :typing)
  (:types
    aircraft - object
    person - object
    city - object
    fuellevel - object
  )
  (:predicates
    (predicate1 ?x - object ?y - object)
    (predicate3 ?x - object ?y - object)
    (predicate4 ?x - object)
    (predicate5 ?x - object)
    (predicate6 ?x - object)
    (predicate7 ?x - object)
    (predicate8 ?x - object ?y - object)
    (at ?p - person ?c - city)
    (in ?p - person ?a - aircraft)
    (at-aircraft ?a - aircraft ?c - city)
    (fuel ?a - aircraft ?f - fuellevel)
  )
  (:action action1
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (predicate1 ?a ?c) (predicate4 ?a) (at ?p ?c))
    :effect (and (not (at ?p ?c)) (in ?p ?a))
  )
  (:action action2
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (predicate1 ?a ?c) (predicate5 ?a) (in ?p ?a))
    :effect (and (not (in ?p ?a)) (at ?p ?c))
  )
  (:action action3
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - fuellevel ?f2 - fuellevel)
    :precondition (and (predicate1 ?a ?to) (predicate8 ?a ?f1) (predicate3 ?from ?to) (at-aircraft ?a ?from))
    :effect (and (not (at-aircraft ?a ?from)) (at-aircraft ?a ?to) (not (predicate8 ?a ?f1)) (predicate8 ?a ?f2))
  )
  (:action action4
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - fuellevel ?f2 - fuellevel ?f3 - fuellevel)
    :precondition (and (predicate1 ?a ?to) (predicate8 ?a ?f1) (predicate3 ?from ?to) (at-aircraft ?a ?from))
    :effect (and (not (at-aircraft ?a ?from)) (at-aircraft ?a ?to) (not (predicate8 ?a ?f1)) (predicate8 ?a ?f2) (predicate8 ?a ?f3))
  )
  (:action action5
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - fuellevel ?f2 - fuellevel)
    :precondition (and (predicate1 ?a ?to) (predicate8 ?a ?f1) (predicate3 ?from ?to) (at-aircraft ?a ?from))
    :effect (and (not (at-aircraft ?a ?from)) (at-aircraft ?a ?to) (not (predicate8 ?a ?f1)) (predicate8 ?a ?f2))
  )
)
```