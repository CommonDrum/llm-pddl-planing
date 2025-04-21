```pddl
(define (domain predicate26)
(:requirements :strips :typing :equality)
(:types
    object - objecttype
    store - objecttype
    agent - objecttype
    location - objecttype
    item - objecttype
)
(:predicates
    (predicate14 ?l1 - location ?l2 - location)
    (predicate31 ?a - agent)
    (predicate30 ?i - item)
    (predicate27 ?l - location)
    (predicate19 ?l - location)
    (predicate20 ?l - location)
    (predicate2 ?a - agent ?l - location)
    (predicate25 ?a - agent)
    (predicate26 ?o - object)
    (predicate28 ?s - store)
    (predicate1 ?o - object ?l - location)
    (predicate13 ?o - object)
    (predicate22 ?s - store ?o - object)
    (predicate7 ?s - store)
    (predicate4 ?o - object)
    (predicate6 ?o - object)
    (predicate3 ?o - object ?l1 - location ?l2 - location)
    (predicate5 ?o - object)
    (predicate29 ?a - agent)
    (predicate24 ?a - agent ?o - object)
    (predicate23 ?a - agent ?l - location)
    (predicate12 ?a - agent ?i - item)
    (predicate32 ?l - location)
    (predicate21 ?l1 - location ?l2 - location)
    (predicate8 ?o - object ?l - location)
    (predicate9 ?o - object ?l - location)
    (predicate10 ?o - object ?l - location)
    (predicate11 ?o - object ?l - location)
    (predicate15 ?o - object ?l - location)
    (predicate16 ?o - object ?l - location)
    (predicate17 ?o - object ?l - location)
    (predicate18 ?o - object ?l - location)
)
(:action action1
    :parameters (?o - object ?from - location ?to - location)
    :precondition (and
        (predicate1 ?o ?from)
        (predicate14 ?from ?to)
        (predicate3 ?o ?from ?to)
    )
    :effect (and
        (not (predicate1 ?o ?from))
        (predicate1 ?o ?to)
    )
)
(:action action2
    :parameters (?o - object ?s - store ?l - location)
    :precondition (and
        (predicate1 ?o ?l)
        (predicate22 ?s ?o)
        (predicate7 ?s)
    )
    :effect (and
        (not (predicate1 ?o ?l))
)
(:action action3
    :parameters (?o - object ?s - store ?l - location)
    :precondition (and
        (predicate22 ?s ?o)
        (predicate7 ?s)
    )
    :effect (and
        (predicate1 ?o ?l))
)
(:action action4
    :parameters (?o - object ?s - store)
    :precondition (and
        (predicate22 ?s ?o)
    )
    :effect (and
        (predicate7 ?s))
)
(:action action5
    :parameters (?o - object ?a - agent ?l - location ?loc - location)
    :precondition (and
        (predicate1 ?o ?loc)
        (predicate24 ?a ?o)
        (predicate23 ?a ?l)
        (predicate21 ?l ?loc)
    )
    :effect (and
        (predicate8 ?o ?l))
)
(:action action6
    :parameters (?o - object ?loc - location ?a - agent ?agent - agent ?i - item)
    :precondition (and
        (predicate8 ?o ?loc)
        (predicate24 ?a ?o)
        (predicate23 ?a ?agent)
        (predicate12 ?a ?i)
    )
    :effect (and
        (predicate9 ?o ?agent))
)
(:action action7
    :parameters (?o - object ?a - agent ?from - location ?to - location ?dest - location)
    :precondition (and
        (predicate1 ?o ?from)
        (predicate2 ?a ?dest)
        (predicate14 ?from ?to)
        (predicate3 ?o ?from ?to)
    )
    :effect (and
        (not (predicate1 ?o ?from))
        (predicate1 ?o ?to))
)
(:action action8
    :parameters (?o - object ?a - agent ?from - location ?to - location ?dest - location)
    :precondition (and
        (predicate1 ?o ?from)
        (predicate2 ?a ?dest)
        (predicate14 ?from ?to)
        (predicate3 ?o ?from ?to)
    )
    :effect (and
        (not (predicate1 ?o ?from))
        (predicate1 ?o ?to))
)
(:action action9
    :parameters (?o - object ?a - agent ?agent - agent ?i - item ?from - location ?to - location)
    :precondition (and
        (predicate9 ?o ?agent)
        (predicate24 ?a ?o)
        (predicate12 ?a ?i)
        (predicate14 ?from ?to)
        (predicate3 ?o ?from ?to)
    )
    :effect (and
        (predicate1 ?o ?to))
)
```