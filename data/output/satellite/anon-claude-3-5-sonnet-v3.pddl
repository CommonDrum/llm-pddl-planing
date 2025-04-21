(define (domain predicate9)
(:requirements :strips :typing)
(:types
    oobbjj
)
(:predicates
    (predicate1 ?x ?y)
    (predicate2 ?x ?y)
    (predicate3 ?x ?y)
    (predicate4 ?x)
    (predicate8 ?x ?y)
    (predicate9 ?x)
    (predicate10 ?x)
    (predicate11 ?x)
    (predicate12 ?x)
)
(:action action1
    :parameters (?x ?y ?z)
    :precondition (and
        (predicate9 ?x)
        (predicate4 ?x)
    )
    :effect (and)
)

(:action action2
    :parameters (?x ?y)
    :precondition (and
        (predicate11 ?x)
        (predicate9 ?y)
        (predicate4 ?y)
    )
    :effect (and
        (predicate1 ?x ?y)
    )
)

(:action action4
    :parameters (?x ?y ?z)
    :precondition (and
        (predicate9 ?x)
        (predicate11 ?y)
        (predicate1 ?y ?x)
    )
    :effect (and)
)

(:action action5
    :parameters (?x ?y ?z ?w)
    :precondition (and
        (predicate9 ?x)
        (predicate11 ?z)
        (predicate12 ?w)
        (predicate1 ?z ?x)
    )
    :effect (and)
)
)