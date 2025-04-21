(define (domain ferry)
(:requirements :strips :typing)

(:predicates
    (not-eq ?x ?y)
    (car ?x)
    (location ?x)
    (at-ferry ?x)
    (at ?x ?y)
    (empty-ferry)
)

(:action sail
    :parameters (?from ?to)
    :precondition (and
        (not-eq ?from ?to)
    )
    :effect (and)
)

(:action board
    :parameters (?obj ?loc)
    :precondition (and
        (car ?obj)
        (at ?obj ?loc)
    )
    :effect (and)
)

(:action debark
    :parameters (?obj ?loc)
    :precondition (and
        (car ?obj)
    )
    :effect (and)
)
)