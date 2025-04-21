(define (domain domain_name)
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
        (not (= ?from ?to))
    )
    :effect (and)
)

(:action board
    :parameters (?obj ?loc)
    :precondition (and
        (car ?obj)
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