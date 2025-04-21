```pddl
(define (domain domain_name)
(:requirements :strips :typing)
(:types
    LOC - object
    DIR - object
    BOX - object
)
(:predicates
    (at-robot ?f - LOC)
    (at ?b - BOX ?f - LOC)
    (adjacent ?from - LOC ?to - LOC ?d - DIR)
    (clear ?f - LOC)
)
(:action move
    :parameters (?from - LOC ?to - LOC ?d - DIR)
    :precondition (and
        (adjacent ?from ?to ?d)
        (clear ?from)
        (clear ?to)
    )
    :effect (and
        (not (clear ?from))
        (clear ?to)
    )
)
(:action push
    :parameters (?from - LOC ?via - LOC ?to - LOC ?d - DIR ?b - BOX)
    :precondition (and
        (adjacent ?from ?via ?d)
        (adjacent ?via ?to ?d)
        (clear ?from)
        (clear ?to)
        (at ?b ?via)
    )
    :effect (and
        (not (clear ?from))
        (clear ?to)
        (not (at ?b ?via))
        (at ?b ?to)
    )
)
)
```