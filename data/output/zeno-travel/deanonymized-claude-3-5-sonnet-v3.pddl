(define (domain domain_name)
(:requirements :strips :typing)
(:types
    object
)
(:predicates
    (at ?obj1 ?obj2)
    (in ?obj1 ?obj2)
    (next ?obj1 ?obj2)
    (aircraft ?obj)
    (person ?obj)
    (city ?obj)
    (flevel ?obj)
    (fuellevel ?obj1 ?obj2)
)

(:action board
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (person ?obj1)
        (at ?obj2 ?obj3)
    )
    :effect (and
        (at ?obj1 ?obj3)
    )
)

(:action debark
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (person ?obj1)
        (at ?obj2 ?obj3)
    )
    :effect (and
        (not (at ?obj1 ?obj3))
    )
)

(:action fly
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (at ?obj1 ?obj2)
        (next ?obj4 ?obj5)
    )
    :effect (and
        (at ?obj1 ?obj3)
    )
)

(:action zoom
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5 ?obj6)
    :precondition (and
        (next ?obj4 ?obj5)
        (next ?obj5 ?obj6)
    )
    :effect (and
        (at ?obj1 ?obj3)
    )
)

(:action refuel
    :parameters (?obj1 ?obj2 ?obj3 ?obj4)
    :precondition (and
        (flevel ?obj3)
        (flevel ?obj4)
    )
    :effect (and
        (at ?obj1 ?obj2)
    )
)
)