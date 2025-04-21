(define (domain domain_name)
(:requirements :typing)
(:types
    type2 type5 type7 type8 type9 type10 - object
)

(:predicates
    (predicate2 ?obj1 ?obj2)
    (predicate3-type2 ?obj1 ?obj2)
    (at ?obj ?loc)
    (in ?obj ?vehicle)
    (at-vehicle ?vehicle ?loc)
)

(:action action1
    :parameters (?obj ?vehicle ?loc)
    :precondition (and
        (at ?obj ?loc)
        (at-vehicle ?vehicle ?loc)
    )
    :effect (and
        (not (at ?obj ?loc))
        (in ?obj ?vehicle)
    )
)

(:action action2
    :parameters (?obj ?vehicle ?loc)
    :precondition (and
        (at ?obj ?loc)
        (at-vehicle ?vehicle ?loc)
    )
    :effect (and
        (not (at ?obj ?loc))
        (in ?obj ?vehicle)
    )
)

(:action action3
    :parameters (?obj ?vehicle ?loc)
    :precondition (and
        (in ?obj ?vehicle)
        (at-vehicle ?vehicle ?loc)
    )
    :effect (and
        (not (in ?obj ?vehicle))
        (at ?obj ?loc)
    )
)

(:action action4
    :parameters (?obj ?vehicle ?loc)
    :precondition (and
        (in ?obj ?vehicle)
        (at-vehicle ?vehicle ?loc)
    )
    :effect (and
        (not (in ?obj ?vehicle))
        (at ?obj ?loc)
    )
)

(:action action5
    :parameters (?vehicle ?from ?to ?city)
    :precondition (and
        (at-vehicle ?vehicle ?from)
    )
    :effect (and
        (not (at-vehicle ?vehicle ?from))
        (at-vehicle ?vehicle ?to)
    )
)

(:action action6
    :parameters (?vehicle ?from ?to)
    :precondition (and
        (at-vehicle ?vehicle ?from)
    )
    :effect (and
        (not (at-vehicle ?vehicle ?from))
        (at-vehicle ?vehicle ?to)
    )
)
)