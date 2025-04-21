```pddl
(define (domain generated_domain)
    (:requirements :strips :typing :conditional-effects)
    (:types object)
    (:predicates
        (link ?x - object ?y - object) ; Corresponds to predicate1
        (stateA ?obj - object)         ; Corresponds to predicate2
        ; predicate3 appears static for all objects, treated as implicit type property
        (ready)                        ; Corresponds to predicate4
        (active ?obj - object)         ; Internal state: object selected for next action
        (original_link ?x - object ?y - object) ; Internal state: tracks original target if action4 was used
    )

    (:action action4 ; Select object x which links to stateA object y
        :parameters (?x - object ?y - object)
        :precondition (and
            (link ?x ?y)
            (stateA ?y)
            (ready)
        )
        :effect (and
            (not (ready))
            (active ?x)
            (original_link ?x ?y)
            ; Link itself is not removed here, but potentially by action3
        )
    )

    (:action action1 ; Select object x which is in stateA
        :parameters (?x - object)
        :precondition (and
            (stateA ?x)
            (ready)
        )
        :effect (and
            (not (ready))
            (active ?x)
            ; stateA is not removed here, but potentially by action3 if x becomes target
        )
    )

    (:action action3 ; Link the active object x to object y (which must be in stateA)
        :parameters (?x - object ?y - object)
        :precondition (and
            (active ?x)
            (stateA ?y)
        )
        :effect (and
            (link ?x ?y) ; Establish the new link
            (ready)
            (not (active ?x))
            (not (stateA ?y)) ; Target y is no longer in stateA
            ; Conditional effects: If x had an original link to some z (meaning action4 selected x),
            ; remove that old link and restore stateA for z.
            (forall (?z - object)
                (when (original_link ?x ?z)
                    (and
                        (not (link ?x ?z)) ; Remove the old link
                        (stateA ?z)        ; Restore stateA for the original target
                        (not (original_link ?x ?z)) ; Clean up internal state predicate
                    )
                )
            )
        )
    )

    (:action action2 ; Deselect the active object x without changing links
        :parameters (?x - object)
        :precondition (and
            (active ?x)
        )
        :effect (and
            (ready)
            (not (active ?x))
            ; Conditional effects: Clean up internal original_link state if it exists
            (forall (?z - object)
                (when (original_link ?x ?z)
                    (not (original_link ?x ?z))
                )
            )
        )
    )
)
```