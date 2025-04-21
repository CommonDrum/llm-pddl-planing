(define (domain domain_name)
(:requirements :strips :typing)
(:types
    person file - object
)

(:predicates
    (origin ?p - person ?f - file)
    (floor ?f - file)
    (passenger ?p - person)
    (destin ?p - person ?f - file)
    (above ?f1 ?f2 - file)
    (lift-at ?f - file)
)

(:action board
    :parameters (?f - file ?p - person)
    :precondition (and
        (floor ?f)
        (passenger ?p)
    )
    :effect (and
        (origin ?p ?f)
    )
)

(:action depart
    :parameters (?f - file ?p - person)
    :precondition (and
        (floor ?f)
        (passenger ?p)
        (origin ?p ?f)
    )
    :effect (and
        (not (origin ?p ?f))
    )
)

(:action up
    :parameters (?f1 ?f2 - file)
    :precondition (and
        (floor ?f1)
        (floor ?f2)
        (above ?f1 ?f2)
    )
    :effect (and)
)

(:action down
    :parameters (?f1 ?f2 - file)
    :precondition (and
        (floor ?f1)
        (floor ?f2)
    )
    :effect (and)
)
)