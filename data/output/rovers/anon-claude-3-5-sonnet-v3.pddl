(define (domain predicate26)
(:requirements :strips :typing)
(:types
    object
)
(:predicates
    (predicate1 ?obj1 ?obj2)
    (predicate2 ?obj1 ?obj2)
    (predicate3 ?obj1 ?obj2 ?obj3)
    (predicate4 ?obj)
    (predicate5 ?obj)
    (predicate6 ?obj)
    (predicate7 ?obj)
    (predicate12 ?obj1 ?obj2)
    (predicate13 ?obj)
    (predicate14 ?obj1 ?obj2)
    (predicate19 ?obj)
    (predicate20 ?obj)
    (predicate21 ?obj1 ?obj2)
    (predicate22 ?obj1 ?obj2)
    (predicate23 ?obj1 ?obj2)
    (predicate24 ?obj1 ?obj2)
    (predicate25 ?obj)
    (predicate26 ?obj)
    (predicate27 ?obj)
    (predicate28 ?obj)
    (predicate29 ?obj)
    (predicate30 ?obj)
    (predicate31 ?obj)
    (predicate32 ?obj)
)

(:action action1
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (predicate13 ?obj1)
        (predicate14 ?obj2 ?obj3)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
    )
)

(:action action2
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (predicate13 ?obj1)
        (predicate28 ?obj2)
        (predicate22 ?obj2 ?obj1)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
    )
)

(:action action3
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (predicate13 ?obj1)
        (predicate28 ?obj2)
        (predicate22 ?obj2 ?obj1)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
    )
)

(:action action4
    :parameters (?obj1 ?obj2)
    :precondition (and
        (predicate13 ?obj1)
        (predicate28 ?obj2)
        (predicate22 ?obj2 ?obj1)
    )
    :effect (and)
)

(:action action5
    :parameters (?obj1 ?obj2 ?obj3 ?obj4)
    :precondition (and
        (predicate13 ?obj1)
        (predicate29 ?obj2)
        (predicate32 ?obj3)
    )
    :effect (and)
)

(:action action6
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (predicate13 ?obj1)
        (predicate32 ?obj3)
        (predicate29 ?obj4)
        (predicate30 ?obj5)
    )
    :effect (and)
)

(:action action7
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (predicate31 ?obj2)
        (predicate13 ?obj1)
        (predicate14 ?obj4 ?obj5)
    )
    :effect (and)
)

(:action action8
    :parameters (?obj1 ?obj2 ?obj3 ?obj4 ?obj5)
    :precondition (and
        (predicate31 ?obj2)
        (predicate13 ?obj1)
        (predicate14 ?obj4 ?obj5)
    )
    :effect (and)
)

(:action action9