```pddl
(define (domain domain_name)
(:requirements :strips :typing)
(:types
    type1 - object
    type2 - object
    type3 - object
)
(:predicates
    (predicate1 ?f - type1)
    (predicate2 ?b - type3 ?f - type1)
    (predicate3 ?from - type1 ?to - type1 ?d - type2)
    (predicate4 ?f - type1)
)
(:action action1
    :parameters (?from - type1 ?to - type1 ?d - type2)
    :precondition (and
        (predicate3 ?from ?to ?d)
        (predicate4 ?from)
        (predicate4 ?to)
    )
    :effect (and
        (not (predicate4 ?from))
        (predicate4 ?to)
    )
)
(:action action2
    :parameters (?from - type1 ?via - type1 ?to - type1 ?d - type2 ?b - type3)
    :precondition (and
        (predicate3 ?from ?via ?d)
        (predicate3 ?via ?to ?d)
        (predicate4 ?from)
        (predicate4 ?to)
        (predicate2 ?b ?via)
    )
    :effect (and
        (not (predicate4 ?from))
        (predicate4 ?to)
        (not (predicate2 ?b ?via))
        (predicate2 ?b ?to)
    )
)
)
```