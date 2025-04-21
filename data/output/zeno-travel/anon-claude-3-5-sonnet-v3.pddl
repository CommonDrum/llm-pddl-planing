(define (domain domain_name)
(:requirements :strips :typing)
(:types
    object
)
(:predicates
    (predicate1 ?obj1 ?obj2)
    (predicate2 ?obj1 ?obj2)
    (predicate3 ?obj1 ?obj2)
    (predicate4 ?obj)
    (predicate5 ?obj)
    (predicate6 ?obj)
    (predicate7 ?obj)
    (predicate8 ?obj1 ?obj2)
)

(:action action1
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (predicate5 ?obj1)
        (predicate1 ?obj2 ?obj3)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
    )
)

(:action action2
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (predicate5 ?obj1)
        (predicate1 ?obj2 ?obj3)
    )
    :effect (and
        (not (predicate1 ?obj1 ?obj3))
    )
)

(:action action3
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (predicate1 ?obj1 ?obj2)
        (predicate3 ?obj4 ?obj5)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
    )
)

(:action action4
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5 ?obj6)
    :precondition (and
        (predicate3 ?obj4 ?obj5)
        (predicate3 ?obj5 ?obj6)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
    )
)

(:action action5
    :parameters (?obj1 ?obj2 ?obj3 ?obj4)
    :precondition (and
        (predicate7 ?obj3)
        (predicate7 ?obj4)
    )
    :effect (and
        (predicate1 ?obj1 ?obj2)
    )
)
)