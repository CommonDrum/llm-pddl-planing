(define (domain domain_name)
(:requirements :typing)
(:types
    city package truck airplane airport location - object
)

(:predicates
    (at ?obj1 ?obj2)
    (in-city ?obj1 ?obj2)
    (at ?obj ?loc)
    (in ?obj ?vehicle)
    (at-vehicle ?vehicle ?loc)
)

(:action LOAD-TRUCK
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

(:action LOAD-AIRPLANE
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

(:action UNLOAD-TRUCK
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

(:action UNLOAD-AIRPLANE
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

(:action DRIVE-TRUCK
    :parameters (?vehicle ?from ?to ?city)
    :precondition (and
        (at-vehicle ?vehicle ?from)
    )
    :effect (and
        (not (at-vehicle ?vehicle ?from))
        (at-vehicle ?vehicle ?to)
    )
)

(:action FLY-AIRPLANE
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