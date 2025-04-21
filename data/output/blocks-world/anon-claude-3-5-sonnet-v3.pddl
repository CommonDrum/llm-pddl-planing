(define (domain domain_name)
(:requirements :strips :typing)
(:types type1)
(:predicates
    (predicate1 ?x ?y - type1)
    (predicate2 ?x - type1)
    (predicate3 ?x ?y - type1)
    (predicate4)
)

(:action action1
    :parameters (?x - type1)
    :precondition (and
        (predicate2 ?x)
    )
    :effect (and
        (not (predicate2 ?x))
    )
)

(:action action2
    :parameters (?x - type1)
    :precondition (and
        (predicate2 ?x)
    )
    :effect (and
        (not (predicate2 ?x))
    )
)

(:action action3
    :parameters (?x ?y - type1)
    :precondition (and
        (predicate2 ?y)
    )
    :effect (and
        (predicate3 ?x ?y)
        (not (predicate2 ?y))
    )
)

(:action action4
    :parameters (?x ?y - type1)
    :precondition (and
        (predicate2 ?x)
        (predicate2 ?y)
    )
    :effect (and
        (predicate1 ?x ?y)
        (not (predicate2 ?x))
        (not (predicate2 ?y))
    )
)
)