(define (domain driverlog)
(:requirements :typing :equality)
(:types
    location locatable - object
    driver truck obj - locatable
    path - object
)

(:predicates
    (OBJ ?obj - locatable)
    (TRUCK ?obj - locatable)
    (LOCATION ?loc - location)
    (DRIVER ?obj - locatable)
    (at ?obj1 ?obj2 - object)
    (link ?loc1 ?loc2 - location)
    (path ?loc1 ?loc2 - location)
    (empty ?obj - locatable)
)

(:action LOAD-TRUCK
    :parameters (?obj1 ?obj2 ?loc - object)
    :precondition (and
        (OBJ ?obj1)
        (at ?obj2 ?loc)
    )
    :effect (and
        (at ?obj1 ?loc)
    )
)

(:action UNLOAD-TRUCK
    :parameters (?obj1 ?obj2 ?loc - object)
    :precondition (and
        (at ?obj2 ?loc)
    )
    :effect (and
        (at ?obj1 ?loc)
    )
)

(:action BOARD-TRUCK
    :parameters (?driver ?vehicle ?loc - object)
    :precondition (and
        (at ?vehicle ?loc)
    )
    :effect (and
        (at ?driver ?loc)
    )
)

(:action DISEMBARK-TRUCK
    :parameters (?driver ?vehicle ?loc - object)
    :precondition (and
        (at ?driver ?loc)
        (at ?vehicle ?loc)
    )
    :effect (and
        (not (at ?driver ?loc))
    )
)

(:action DRIVE-TRUCK
    :parameters (?vehicle ?from ?to ?driver - object)
    :precondition (and
        (at ?vehicle ?from)
        (at ?driver ?from)
        (or (link ?from ?to) (path ?from ?to))
    )
    :effect (and
        (not (at ?vehicle ?from))
        (at ?vehicle ?to)
    )
)

(:action WALK
    :parameters (?driver ?from ?to - object)
    :precondition (and
        (at ?driver ?from)
        (or (link ?from ?to) (path ?from ?to))
    )
    :effect (and
        (not (at ?driver ?from))
        (at ?driver ?to)
    )
)
)