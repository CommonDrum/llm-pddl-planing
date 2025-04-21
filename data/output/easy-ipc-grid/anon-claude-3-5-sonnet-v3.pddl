(define (domain domain_name)
(:requirements :typing)
(:types
    type1 type2 type3 - object
)

(:predicates
    (predicate1 ?x ?y - type1)
    (predicate4 ?x - type3 ?y - type1)
    (predicate4-robot ?x - type1)
    (predicate6 ?x - type1)
    (predicate8 ?x - type1)
    (lock-type2 ?x - type1 ?y - type2)
    (type3-type2 ?x - type3 ?y - type2)
)

(:action action1
    :parameters (?from - type1 ?to - type1 ?key - type3 ?shape - type2)
    :precondition (and
        (predicate6 ?to)
        (lock-type2 ?to ?shape)
        (predicate4 ?key ?from)
        (type3-type2 ?key ?shape)
        (predicate1 ?from ?to)
    )
    :effect (and
        (predicate8 ?to)
        (not (predicate6 ?to))
    )
)

(:action action2
    :parameters (?from - type1 ?to - type1)
    :precondition (and
        (predicate1 ?from ?to)
    )
    :effect (and
        (predicate4-robot ?to)
        (not (predicate4-robot ?from))
    )
)

(:action action3
    :parameters (?loc - type1 ?key - type3)
    :precondition (and
        (predicate4-robot ?loc)
    )
    :effect (and
        (predicate4 ?key ?loc)
    )
)
)