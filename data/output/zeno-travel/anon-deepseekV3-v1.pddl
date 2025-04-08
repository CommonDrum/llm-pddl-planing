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
    (predicate1 ?p - person)
    (predicate2 ?a - aircraft)
    (predicate3 ?f1 - flevel ?f2 - flevel)
    (predicate4 ?o - (either person aircraft) ?c - city)
    (predicate5 ?f - flevel)
    (predicate7 ?a - aircraft ?f - flevel)
    (predicate8 ?c - city)
  )
  (:action action1
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (predicate1 ?p) (predicate2 ?a) (predicate4 ?a ?c) (predicate4 ?p ?c))
    :effect (and (not (predicate4 ?p ?c)) (not (predicate1 ?p)))
  )
  (:action action2
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and (predicate4 ?a ?c) (not (predicate1 ?p))))
    :effect (and (predicate4 ?p ?c) (predicate1 ?p))
  )
  (:action action3
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - flevel ?f2 - flevel)
    :precondition (and (predicate4 ?a ?from) (predicate7 ?a ?f1) (predicate3 ?f2 ?f1))
    :effect (and (not (predicate4 ?a ?from)) (predicate4 ?a ?to) (not (predicate7 ?a ?f1)) (predicate7 ?a ?f2))
  )
  (:action action4
    :parameters (?a - aircraft ?from - city ?to - city ?f1 - flevel ?f2 - flevel ?f3 - flevel)
    :precondition (and (predicate4 ?a ?from) (predicate7 ?a ?f1) (predicate3 ?f2 ?f1) (predicate3 ?f3 ?f2))
    :effect (and (not (predicate4 ?a ?from)) (predicate4 ?a ?to) (not (predicate7 ?a ?f1)) (predicate7 ?a ?f3))
  )
  (:action action5
    :parameters (?a - aircraft ?c - city ?f1 - flevel ?f2 - flevel)
    :precondition (and (predicate4 ?a ?c) (predicate7 ?a ?f1) (predicate3 ?f2 ?f1))
    :effect (and (not (predicate7 ?a ?f1)) (predicate7 ?a ?f2))
  )
)
```