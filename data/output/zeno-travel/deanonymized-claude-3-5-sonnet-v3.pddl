(define (domain zenotravel)
(:requirements :strips :typing)
(:types
    oobbjj
)
(:predicates
    (at ?x ?y)
    (in ?x ?y)
    (next ?x ?y)
    (aircraft ?x)
    (person ?x)
    (city ?x)
    (flevel ?x)
    (fuellevel ?x ?y)
)

(:action board
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (at ?obj2 ?obj3)
    )
    :effect (and
        (at ?obj1 ?obj3)
    )
)

(:action debark
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (at ?obj2 ?obj3)
    )
    :effect (and
        (at ?obj1 ?obj3)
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
        (at ?obj1 ?obj2)
        (flevel ?obj3)
        (flevel ?obj4)
    )
    :effect (and
        (at ?obj1 ?obj2)
    )
)
)