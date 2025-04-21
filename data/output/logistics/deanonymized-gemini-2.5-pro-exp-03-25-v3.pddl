```pddl
(define (domain logistics)
  (:requirements :typing :strips)

  (:types
    object ; General supertype
    package vehicle location city - object
    truck airplane - vehicle ; Trucks and airplanes are specific types of vehicles
    airport post_office - location ; Airports and post offices are specific types of locations
  )

  (:predicates
    (at ?obj - (either package vehicle) ?loc - location) ; A package or a vehicle is at a location
    (in ?pkg - package ?veh - vehicle)                 ; A package is inside a vehicle
    (in-city ?loc - location ?cit - city)              ; A location is within a specific city
  )

  ;; Action to load a package onto a truck at a location
  (:action load-truck
    :parameters (?pkg - package ?truck - truck ?loc - location)
    :precondition (and
      (at ?pkg ?loc)    ; Package must be at the location
      (at ?truck ?loc)  ; Truck must be at the location
    )
    :effect (and
      (not (at ?pkg ?loc)) ; Package is no longer at the location
      (in ?pkg ?truck)     ; Package is now in the truck
    )
  )

  ;; Action to unload a package from a truck at a location
  (:action unload-truck
    :parameters (?pkg - package ?truck - truck ?loc - location)
    :precondition (and
      (in ?pkg ?truck)    ; Package must be inside the truck
      (at ?truck ?loc)  ; Truck must be at the location
    )
    :effect (and
      (not (in ?pkg ?truck)) ; Package is no longer in the truck
      (at ?pkg ?loc)         ; Package is now at the location
    )
  )

  ;; Action to load a package onto an airplane at an airport
  (:action load-airplane
    :parameters (?pkg - package ?airplane - airplane ?loc - airport) ; Location must be an airport
    :precondition (and
      (at ?pkg ?loc)      ; Package must be at the airport
      (at ?airplane ?loc) ; Airplane must be at the airport
    )
    :effect (and
      (not (at ?pkg ?loc))   ; Package is no longer at the airport
      (in ?pkg ?airplane)    ; Package is now in the airplane
    )
  )

  ;; Action to unload a package from an airplane at an airport
  (:action unload-airplane
    :parameters (?pkg - package ?airplane - airplane ?loc - airport) ; Location must be an airport
    :precondition (and
      (in ?pkg ?airplane) ; Package must be inside the airplane
      (at ?airplane ?loc) ; Airplane must be at the airport
    )
    :effect (and
      (not (in ?pkg ?airplane)) ; Package is no longer in the airplane
      (at ?pkg ?loc)            ; Package is now at the airport
    )
  )

  ;; Action to drive a truck between two locations within the same city
  (:action drive-truck
    :parameters (?truck - truck ?loc-from - location ?loc-to - location ?city - city)
    :precondition (and
      (at ?truck ?loc-from)     ; Truck must be at the starting location
      (in-city ?loc-from ?city) ; Starting location must be in the specified city
      (in-city ?loc-to ?city)   ; Destination location must be in the same city
    )
    :effect (and
      (not (at ?truck ?loc-from)) ; Truck is no longer at the starting location
      (at ?truck ?loc-to)         ; Truck is now at the destination location
    )
  )

  ;; Action to fly an airplane between two airports
  (:action fly-airplane
    :parameters (?airplane - airplane ?loc-from - airport ?loc-to - airport) ; Locations must be airports
    :precondition (and
      (at ?airplane ?loc-from) ; Airplane must be at the starting airport
    )
    :effect (and
      (not (at ?airplane ?loc-from)) ; Airplane is no longer at the starting airport
      (at ?airplane ?loc-to)         ; Airplane is now at the destination airport
    )
  )
)
```