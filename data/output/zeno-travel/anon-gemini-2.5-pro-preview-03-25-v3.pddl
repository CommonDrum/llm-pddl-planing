```pddl
(define (domain derived_domain)
    (:requirements :typing :strips)

    (:types
        vehicle package person location fuel-level - object
        movable - (either package person)
    )

    (:predicates
        (at ?obj - (either vehicle movable) ?loc - location) ; Object (vehicle/package/person) is at location
        (in ?mov - movable ?veh - vehicle)                 ; Movable (package/person) is in vehicle
        (fuel-level ?veh - vehicle ?fl - fuel-level)       ; Vehicle has fuel level fl
        (fuel-successor ?fl1 - fuel-level ?fl2 - fuel-level) ; fl2 is the next level after fl1 (e.g., level 1 -> level 2)
    )

    ; Action to load a package into a vehicle at a location
    ; Corresponds to action1 with a package
    (:action LOAD-PACKAGE
        :parameters (?pkg - package ?veh - vehicle ?loc - location)
        :precondition (and
            (at ?pkg ?loc)
            (at ?veh ?loc)
        )
        :effect (and
            (not (at ?pkg ?loc))
            (in ?pkg ?veh)
        )
    )

    ; Action to load a person into a vehicle at a location
    ; Corresponds to action1 with a person
    (:action LOAD-PERSON
        :parameters (?per - person ?veh - vehicle ?loc - location)
        :precondition (and
            (at ?per ?loc)
            (at ?veh ?loc)
        )
        :effect (and
            (not (at ?per ?loc))
            (in ?per ?veh)
        )
    )

    ; Action to unload a package from a vehicle at a location
    ; Corresponds to action2 with a package
    (:action UNLOAD-PACKAGE
        :parameters (?pkg - package ?veh - vehicle ?loc - location)
        :precondition (and
            (in ?pkg ?veh)
            (at ?veh ?loc)
        )
        :effect (and
            (not (in ?pkg ?veh))
            (at ?pkg ?loc)
        )
    )

    ; Action to unload a person from a vehicle at a location
    ; Corresponds to action2 with a person
    (:action UNLOAD-PERSON
        :parameters (?per - person ?veh - vehicle ?loc - location)
        :precondition (and
            (in ?per ?veh)
            (at ?veh ?loc)
        )
        :effect (and
            (not (in ?per ?veh))
            (at ?per ?loc)
        )
    )

    ; Action for a vehicle to move between locations, consuming 1 unit of fuel
    ; Corresponds to action3
    (:action MOVE
        :parameters (?veh - vehicle ?loc-from - location ?loc-to - location ?fuel-curr - fuel-level ?fuel-next - fuel-level)
        :precondition (and
            (at ?veh ?loc-from)
            (fuel-level ?veh ?fuel-curr)
            (fuel-successor ?fuel-next ?fuel-curr) ; Fuel decreases: next level precedes current level
        )
        :effect (and
            (not (at ?veh ?loc-from))
            (at ?veh ?loc-to)
            (not (fuel-level ?veh ?fuel-curr))
            (fuel-level ?veh ?fuel-next)
        )
    )

    ; Action for a vehicle to move between locations, consuming 2 units of fuel
    ; Corresponds to action4
    (:action MOVE-FAR
        :parameters (?veh - vehicle ?loc-from - location ?loc-to - location ?fuel-curr - fuel-level ?fuel-next1 - fuel-level ?fuel-next2 - fuel-level)
        :precondition (and
            (at ?veh ?loc-from)
            (fuel-level ?veh ?fuel-curr)
            (fuel-successor ?fuel-next1 ?fuel-curr)  ; Fuel decreases: next1 precedes curr
            (fuel-successor ?fuel-next2 ?fuel-next1) ; Fuel decreases: next2 precedes next1
        )
        :effect (and
            (not (at ?veh ?loc-from))
            (at ?veh ?loc-to)
            (not (fuel-level ?veh ?fuel-curr))
            (fuel-level ?veh ?fuel-next2)
        )
    )

    ; Action for a vehicle to refuel at a location, increasing fuel by 1 unit
    ; Corresponds to action5
    (:action REFUEL
        :parameters (?veh - vehicle ?loc - location ?fuel-curr - fuel-level ?fuel-next - fuel-level)
        :precondition (and
            (at ?veh ?loc)
            (fuel-level ?veh ?fuel-curr)
            (fuel-successor ?fuel-curr ?fuel-next) ; Fuel increases: next level succeeds current level
        )
        :effect (and
            (not (fuel-level ?veh ?fuel-curr))
            (fuel-level ?veh ?fuel-next)
        )
    )
)
```