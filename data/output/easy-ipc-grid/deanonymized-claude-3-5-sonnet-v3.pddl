(define (domain domain_name)
(:requirements :typing)
(:types
    place shape key - object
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
    :parameters (?from - place ?to - place ?key - key ?shape - shape)
    :precondition (and
        (locked ?to)
        (lock-shape ?to ?shape)
        (at ?key ?from)
        (key-shape ?key ?shape)
        (conn ?from ?to)
    )
    :effect (and
        (open ?to)
        (not (locked ?to))
    )
)

(:action move
    :parameters (?from - place ?to - place)
    :precondition (and
        (conn ?from ?to)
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
    )
    :effect (and
        (at ?key ?loc)
    )
)
)