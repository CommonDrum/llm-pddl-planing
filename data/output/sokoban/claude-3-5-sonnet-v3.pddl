(define (domain sokoban)
(:requirements :typing)
(:types 
    LOC BOX DIR
)

(:predicates
    (at-robot ?l - LOC)
    (at ?b - BOX ?l - LOC)
    (clear ?l - LOC)
    (adjacent ?from ?to - LOC ?dir - DIR)
)

(:action move
    :parameters (?from ?to - LOC ?dir - DIR)
    :precondition (and
        (at-robot ?from)
        (clear ?to)
        (adjacent ?from ?to ?dir)
    )
    :effect (and
        (not (at-robot ?from))
        (at-robot ?to)
    )
)

(:action push
    :parameters (?from ?mid ?to - LOC ?dir - DIR ?b - BOX)
    :precondition (and
        (at-robot ?from)
        (at ?b ?mid)
        (clear ?to)
        (adjacent ?from ?mid ?dir)
        (adjacent ?mid ?to ?dir)
    )
    :effect (and
        (not (at-robot ?from))
        (not (at ?b ?mid))
        (not (clear ?to))
        (at-robot ?mid)
        (clear ?from)
        (at ?b ?to)
    )
)
)