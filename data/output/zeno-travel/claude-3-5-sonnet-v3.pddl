(define (domain zenotravel)
(:requirements :typing :fluents)
(:types
    aircraft person city flevel
)
(:predicates
    (at ?x - (either aircraft person) ?c - city)
    (in ?p - person ?a - aircraft)
    (aircraft ?a - aircraft)
    (person ?p - person)
    (city ?c - city)
    (next ?f1 ?f2 - flevel)
    (flevel ?f - flevel)
    (fuellevel ?a - aircraft ?f - flevel)
)

(:action board
    :parameters (?p - person ?a - aircraft ?c - city)
    :precondition (and
        (person ?p)
        (aircraft ?a)
        (city ?c)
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
        (person ?p)
        (aircraft ?a)
        (city ?c)
        (in ?p ?a)
        (at ?a ?c)
    )
    :effect (and
        (not (in ?p ?a))
        (at ?p ?c)
    )
)

(:action fly
    :parameters (?a - aircraft ?c1 ?c2 - city ?f1 ?f2 - flevel)
    :precondition (and
        (aircraft ?a)
        (city ?c1)
        (city ?c2)
        (at ?a ?c1)
        (fuellevel ?a ?f1)
        (next ?f2 ?f1)
    )
    :effect (and
        (not (at ?a ?c1))
        (at ?a ?c2)
        (not (fuellevel ?a ?f1))
        (fuellevel ?a ?f2)
    )
)

(:action zoom
    :parameters (?a - aircraft ?c1 ?c2 - city ?f1 ?f2 ?f3 - flevel)
    :precondition (and
        (aircraft ?a)
        (city ?c1)
        (city ?c2)
        (at ?a ?c1)
        (fuellevel ?a ?f1)
        (next ?f2 ?f1)
        (next ?f3 ?f2)
    )
    :effect (and
        (not (at ?a ?c1))
        (at ?a ?c2)
        (not (fuellevel ?a ?f1))
        (fuellevel ?a ?f3)
    )
)

(:action refuel
    :parameters (?a - aircraft ?c - city ?f1 ?f2 - flevel)
    :precondition (and
        (aircraft ?a)
        (city ?c)
        (at ?a ?c)
        (fuellevel ?a ?f1)
        (next ?f1 ?f2)
    )
    :effect (and
        (not (fuellevel ?a ?f1))
        (fuellevel ?a ?f2)
    )
)
)