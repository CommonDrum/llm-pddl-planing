(define (domain grid)
(:requirements :typing :equality)
(:types
    place shape key - oobbjj
)

(:predicates
    (conn ?x ?y - place)
    (at ?x - key ?y - place)
    (at-robot ?x - place)
    (locked ?x - place)
    (open ?x - place)
    (lock-shape ?x - place ?y - shape)
    (key-shape ?x - key ?y - shape)
)

(:action unlock
    :parameters (?from ?to - place ?key - key ?shape - shape)
    :precondition (and
        (at-robot ?from)
        (conn ?from ?to)
        (locked ?to)
        (lock-shape ?to ?shape)
        (key-shape ?key ?shape)
        (at ?key ?from)
    )
    :effect (and
        (not (locked ?to))
        (open ?to)
        (not (at ?key ?from))
    )
)

(:action move
    :parameters (?from ?to - place)
    :precondition (and
        (at-robot ?from)
        (conn ?from ?to)
        (open ?to)
    )
    :effect (and
        (at-robot ?to)
        (not (at-robot ?from))
    )
)

(:action pickup
    :parameters (?loc - place ?key - key)
    :precondition (and
        (at-robot ?loc)
        (not (at ?key ?loc))
    )
    :effect (and
        (at ?key ?loc)
    )
)
)