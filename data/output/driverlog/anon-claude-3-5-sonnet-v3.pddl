(define (domain driverlog)
(:requirements :typing :equality)
(:types
    location locatable - oobbjj
    driver truck obj - locatable
    path - oobbjj
)

(:predicates
    (predicate1 ?obj - locatable)
    (predicate2 ?obj - locatable)
    (predicate3 ?loc - location)
    (predicate4 ?obj - locatable)
    (predicate5 ?obj1 ?obj2 - oobbjj)
    (predicate8 ?loc1 ?loc2 - location)
    (predicate9 ?loc1 ?loc2 - location)
    (predicate10 ?obj - locatable)
)

(:action action1
    :parameters (?obj1 ?obj2 ?loc - oobbjj)
    :precondition (and
        (predicate1 ?obj1)
        (predicate5 ?obj2 ?loc)
    )
    :effect (and
        (predicate5 ?obj1 ?loc)
    )
)

(:action action2
    :parameters (?obj1 ?obj2 ?loc - oobbjj)
    :precondition (and
        (predicate5 ?obj2 ?loc)
    )
    :effect (and
        (predicate5 ?obj1 ?loc)
    )
)

(:action action3
    :parameters (?driver ?vehicle ?loc - oobbjj)
    :precondition (and
        (predicate5 ?vehicle ?loc)
    )
    :effect (and
        (predicate5 ?driver ?loc)
    )
)

(:action action4
    :parameters (?driver ?vehicle ?loc - oobbjj)
    :precondition (and
        (predicate5 ?driver ?loc)
        (predicate5 ?vehicle ?loc)
    )
    :effect (and
        (not (predicate5 ?driver ?loc))
    )
)

(:action action5
    :parameters (?vehicle ?from ?to ?driver - oobbjj)
    :precondition (and
        (predicate5 ?vehicle ?from)
        (predicate5 ?driver ?from)
        (or (predicate8 ?from ?to) (predicate9 ?from ?to))
    )
    :effect (and
        (not (predicate5 ?vehicle ?from))
        (predicate5 ?vehicle ?to)
    )
)

(:action action6
    :parameters (?driver ?from ?to - oobbjj)
    :precondition (and
        (predicate5 ?driver ?from)
        (or (predicate8 ?from ?to) (predicate9 ?from ?to))
    )
    :effect (and
        (not (predicate5 ?driver ?from))
        (predicate5 ?driver ?to)
    )
)
)