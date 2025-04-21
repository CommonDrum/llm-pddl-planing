(define (domain domain_name)
(:requirements :strips :typing)

(:predicates
    (predicate1 ?x ?y)
    (predicate2 ?x)
    (predicate3 ?x)
    (predicate4 ?x)
    (predicate5 ?x ?y)
    (predicate6)
)

(:action action1
    :parameters (?from ?to)
    :precondition (and
        (not (= ?from ?to))
    )
    :effect (and)
)

(:action action2
    :parameters (?obj ?loc)
    :precondition (and
        (predicate2 ?obj)
    )
    :effect (and)
)

(:action action3
    :parameters (?obj ?loc)
    :precondition (and
        (predicate2 ?obj)
    )
    :effect (and)
)
)