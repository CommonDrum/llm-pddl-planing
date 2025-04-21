(define (domain satellite)
    (:requirements :strips :typing)
    (:types
        satellite
        instrument
        direction
        mode
        calibration_target
    )

    (:predicates
        (predicate1 ?i - instrument ?s - satellite)
        (predicate2 ?i - instrument ?m - mode)
        (predicate3 ?s - satellite ?d - direction)
        (predicate4 ?s - satellite)
        (predicate8 ?i - instrument ?d - direction)
        (predicate9 ?s - satellite)
        (predicate10 ?d - direction)
        (predicate11 ?i - instrument)
        (predicate12 ?m - mode)
    )

    (:action action1
        :parameters (?s - satellite ?d1 - direction ?d2 - direction)
        :precondition (and
            (predicate9 ?s)
            (predicate3 ?s ?d2)
            (predicate10 ?d1)
            (predicate10 ?d2)
        )
        :effect (and
            (not (predicate3 ?s ?d2))
            (predicate3 ?s ?d1)
        )
    )

    (:action action2
        :parameters (?i - instrument ?s - satellite)
        :precondition (and
            (predicate11 ?i)
            (predicate9 ?s)
            (predicate1 ?i ?s)
        )
        :effect (and
            (not (predicate1 ?i ?s))
        )
    )

    (:action action4
        :parameters (?s - satellite ?i - instrument ?d - direction)
        :precondition (and
            (predicate3 ?s ?d)
            (predicate4 ?s)
            (predicate11 ?i)
        )
        :effect (and
            (predicate1 ?i ?s)
        )
    )

    (:action action5
        :parameters (?s - satellite ?d - direction ?i - instrument ?m - mode)
        :precondition (and
            (predicate3 ?s ?d)
            (predicate1 ?i ?s)
            (predicate2 ?i ?m)
            (predicate12 ?m)
            (predicate8 ?i ?d)
        )
        :effect (and
            (predicate8 ?i ?d)
        )
    )
)