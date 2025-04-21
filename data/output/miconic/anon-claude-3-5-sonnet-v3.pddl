(define (domain domain_name)
(:requirements :strips :typing)
(:types
    person file - object
)

(:predicates
    (predicate1 ?p - person ?f - file)
    (predicate2 ?f - file)
    (predicate3 ?p - person)
    (predicate4 ?p - person ?f - file)
    (predicate5 ?f1 ?f2 - file)
    (predicate8 ?f - file)
)

(:action action1
    :parameters (?f - file ?p - person)
    :precondition (and
        (predicate2 ?f)
        (predicate3 ?p)
    )
    :effect (and
        (predicate1 ?p ?f)
    )
)

(:action action2
    :parameters (?f - file ?p - person)
    :precondition (and
        (predicate2 ?f)
        (predicate3 ?p)
        (predicate1 ?p ?f)
    )
    :effect (and
        (not (predicate1 ?p ?f))
    )
)

(:action action3
    :parameters (?f1 ?f2 - file)
    :precondition (and
        (predicate2 ?f1)
        (predicate2 ?f2)
        (predicate5 ?f1 ?f2)
    )
    :effect (and)
)

(:action action4
    :parameters (?f1 ?f2 - file)
    :precondition (and
        (predicate2 ?f1)
        (predicate2 ?f2)
    )
    :effect (and)
)
)