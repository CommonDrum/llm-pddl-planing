(define (domain sokoban)
(:requirements :typing)
(:types
    LOC DIR BOX
)
(:predicates
    (at-robot ?x - LOC)
    (at ?x - BOX ?y - LOC)
    (adjacent ?x - LOC ?y - LOC ?z - DIR)
    (clear ?x - LOC)
)
(:action move
    :parameters (?from - LOC ?to - LOC ?dir - DIR)
    :precondition (and
        (adjacent ?from ?to ?dir)
        (clear ?from)
        (clear ?to)
    )
    :effect (and
        (not (clear ?from))
        (clear ?to)
    )
)
(:action push
    :parameters (?from - LOC ?mid - LOC ?to - LOC ?dir - DIR ?box - BOX)
    :precondition (and
        (adjacent ?from ?mid ?dir)
        (adjacent ?mid ?to ?dir)
        (clear ?from)
        (clear ?to)
        (at ?box ?mid)
    )
    :effect (and
        (not (clear ?from))
        (clear ?to)
        (not (at ?box ?mid))
        (at ?box ?to)
    )
)
)