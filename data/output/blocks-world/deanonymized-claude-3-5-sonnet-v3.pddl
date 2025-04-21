(define (domain domain_name)
(:requirements :strips :typing)
(:types block)
(:predicates
    (on ?x ?y - block)
    (ontable ?x - block)
    (clear ?x ?y - block)
    (handempty)
)

(:action pick-up
    :parameters (?x - block)
    :precondition (and
        (ontable ?x)
    )
    :effect (and
        (not (ontable ?x))
    )
)

(:action put-down
    :parameters (?x - block)
    :precondition (and
        (ontable ?x)
    )
    :effect (and
        (not (ontable ?x))
    )
)

(:action stack
    :parameters (?x ?y - block)
    :precondition (and
        (ontable ?y)
    )
    :effect (and
        (clear ?x ?y)
        (not (ontable ?y))
    )
)

(:action unstack
    :parameters (?x ?y - block)
    :precondition (and
        (ontable ?x)
        (ontable ?y)
    )
    :effect (and
        (on ?x ?y)
        (not (ontable ?x))
        (not (ontable ?y))
    )
)
)