(define (domain domain_name)
(:requirements :typing)
(:types
    DIR BOX LOC - object
)
(:predicates
    (at-robot ?v0 - LOC)
    (at ?v0 - BOX ?v1 - LOC)
    (adjacent ?v0 - LOC ?v1 - LOC ?v2 - DIR)
    (clear ?v0 - LOC)
)
(:action move
    :parameters (?from - LOC ?to - LOC ?dir - DIR)
    :precondition (and
        (adjacent ?from ?to ?dir)
        (clear ?from)
    )
    :effect (and
        (not (clear ?from))
        (clear ?to)
    )
)
(:action push
    :parameters (?from - LOC ?through - LOC ?to - LOC ?dir - DIR ?box - BOX)
    :precondition (and
        (adjacent ?from ?through ?dir)
        (adjacent ?through ?to ?dir)
        (at ?box ?from)
        (clear ?through)
        (clear ?to)
    )
    :effect (and
        (not (at ?box ?from))
        (at ?box ?to)
    )
)
)