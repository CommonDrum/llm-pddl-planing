(define (domain zenotravel)
(:requirements :strips :typing)
(:types
    object
)
(:predicates
    (predicate1 ?x ?y)
    (predicate2 ?x ?y)
    (predicate3 ?x ?y)
    (predicate4 ?x)
    (predicate5 ?x)
    (predicate6 ?x)
    (predicate7 ?x)
    (predicate8 ?x ?y)
)

(:action action1
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (predicate1 ?obj2 ?obj3)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
    )
)

(:action action2
    :parameters (?obj1 ?obj2 ?obj3)
    :precondition (and
        (predicate1 ?obj2 ?obj3)
    )
    :effect (and
        (predicate1 ?obj1 ?obj3)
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
        (predicate1 ?obj1 ?obj2)
        (predicate7 ?obj3)
        (predicate7 ?obj4)
    )
    :effect (and
        (predicate1 ?obj1 ?obj2)
    )
)
)