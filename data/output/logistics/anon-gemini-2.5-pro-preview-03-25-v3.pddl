```pddl
(define (domain logistics)
  (:requirements :strips :typing)

  (:types
    package city - object
    location - object
        airport post_office - location
    vehicle - object
        truck airplane - vehicle
  )

  (:predicates
    (at ?obj - (either package vehicle) ?loc - location)
    (in ?pkg - package ?veh - vehicle)
    (in_city ?loc - location ?cit - city)
  )

  (:action LOAD-TRUCK
    :parameters (?pkg - package ?truck - truck ?loc - location)
    :precondition (and
        (at ?pkg ?loc)
        (at ?truck ?loc)
    )
    :effect (and
        (not (at ?pkg ?loc))
        (in ?pkg ?truck)
    )
  )

  (:action UNLOAD-TRUCK
    :parameters (?pkg - package ?truck - truck ?loc - location)
    :precondition (and
        (in ?pkg ?truck)
        (at ?truck ?loc)
    )
    :effect (and
        (not (in ?pkg ?truck))
        (at ?pkg ?loc)
    )
  )

  (:action LOAD-AIRPLANE
    :parameters (?pkg - package ?airplane - airplane ?apt - airport)
    :precondition (and
        (at ?pkg ?apt)
        (at ?airplane ?apt)
    )
    :effect (and
        (not (at ?pkg ?apt))
        (in ?pkg ?airplane)
    )
  )

  (:action UNLOAD-AIRPLANE
    :parameters (?pkg - package ?airplane - airplane ?apt - airport)
    :precondition (and
        (in ?pkg ?airplane)
        (at ?airplane ?apt)
    )
    :effect (and
        (not (in ?pkg ?airplane))
        (at ?pkg ?apt)
    )
  )

  (:action DRIVE-TRUCK
    :parameters (?truck - truck ?loc-from - location ?loc-to - location ?city - city)
    :precondition (and
        (at ?truck ?loc-from)
        (in_city ?loc-from ?city)
        (in_city ?loc-to ?city)
    )
    :effect (and
        (not (at ?truck ?loc-from))
        (at ?truck ?loc-to)
    )
  )

  (:action FLY-AIRPLANE
    :parameters (?airplane - airplane ?apt-from - airport ?apt-to - airport)
    :precondition (and
        (at ?airplane ?apt-from)
    )
    :effect (and
        (not (at ?airplane ?apt-from))
        (at ?airplane ?apt-to)
    )
  )
)
```