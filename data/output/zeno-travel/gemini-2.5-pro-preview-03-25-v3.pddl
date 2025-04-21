```pddl
(define (domain zenotravel)
    (:requirements :strips :typing)
    (:types
        aircraft person city flevel - object
    )
    (:predicates
        (at ?obj - object ?loc - city)
        (in ?p - person ?a - aircraft)
        (fuellevel ?a - aircraft ?fl - flevel)
        (next ?fl1 - flevel ?fl2 - flevel)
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

    (:action fly
        :parameters (?a - aircraft ?from - city ?to - city ?fl1 - flevel ?fl2 - flevel)
        :precondition (and
            (at ?a ?from)
            (fuellevel ?a ?fl1)
            (next ?fl2 ?fl1)
        )
        :effect (and
            (not (at ?a ?from))
            (at ?a ?to)
            (not (fuellevel ?a ?fl1))
            (fuellevel ?a ?fl2)
        )
    )

    (:action zoom ; Fly consuming two fuel levels
        :parameters (?a - aircraft ?from - city ?to - city ?fl1 - flevel ?fl2 - flevel ?fl3 - flevel)
        :precondition (and
            (at ?a ?from)
            (fuellevel ?a ?fl1)
            (next ?fl2 ?fl1)
            (next ?fl3 ?fl2)
        )
        :effect (and
            (not (at ?a ?from))
            (at ?a ?to)
            (not (fuellevel ?a ?fl1))
            (fuellevel ?a ?fl3)
        )
    )

    (:action refuel
        :parameters (?a - aircraft ?c - city ?fl1 - flevel ?fl2 - flevel)
        :precondition (and
            (at ?a ?c)
            (fuellevel ?a ?fl1)
            (next ?fl1 ?fl2)
        )
        :effect (and
            (not (fuellevel ?a ?fl1))
            (fuellevel ?a ?fl2)
        )
    )
)
```