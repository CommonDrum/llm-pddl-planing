(define (domain domain_name)
(:requirements :typing)
(:types
    type2 type3 type1 - object
)
(:predicates
    (predicate1 ?v0 - type1)
    (predicate2 ?v0 - type3 ?v1 - type1)
    (predicate3 ?v0 - type1 ?v1 - type1 ?v2 - type2)
    (predicate4 ?v0 - type1)
)
(:action action1
    :parameters (?from - type1 ?to - type1 ?dir - type2)
    :precondition (and
        (predicate3 ?from ?to ?dir)
        (predicate4 ?from)
    )
    :effect (and
        (not (predicate4 ?from))
        (predicate4 ?to)
    )
)
(:action action2
    :parameters (?from - type1 ?through - type1 ?to - type1 ?dir - type2 ?box - type3)
    :precondition (and
        (predicate3 ?from ?through ?dir)
        (predicate3 ?through ?to ?dir)
        (predicate2 ?box ?from)
        (predicate4 ?through)
        (predicate4 ?to)
    )
    :effect (and
        (not (predicate2 ?box ?from))
        (predicate2 ?box ?to)
    )
)
)