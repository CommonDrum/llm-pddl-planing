(define (domain sokoban)
(:requirements :typing)
(:types
    type1 type2 type3
)
(:predicates
    (predicate1 ?x - type1)
    (predicate2 ?x - type3 ?y - type1)
    (predicate3 ?x - type1 ?y - type1 ?z - type2)
    (predicate4 ?x - type1)
)
(:action action1
    :parameters (?from - type1 ?to - type1 ?dir - type2)
    :precondition (and
        (predicate3 ?from ?to ?dir)
        (predicate4 ?from)
        (predicate4 ?to)
    )
    :effect (and
        (not (predicate4 ?from))
        (predicate4 ?to)
    )
)
(:action action2
    :parameters (?from - type1 ?mid - type1 ?to - type1 ?dir - type2 ?box - type3)
    :precondition (and
        (predicate3 ?from ?mid ?dir)
        (predicate3 ?mid ?to ?dir)
        (predicate4 ?from)
        (predicate4 ?to)
        (predicate2 ?box ?mid)
    )
    :effect (and
        (not (predicate4 ?from))
        (predicate4 ?to)
        (not (predicate2 ?box ?mid))
        (predicate2 ?box ?to)
    )
)
)