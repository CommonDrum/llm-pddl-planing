Here is the PDDL domain code based on the analysis:

```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  
  (:types
    city - object
    package - object
    truck - object
    airplane - object
    airport - object
    location - object
    truck - object
    position - object
    apartment - object
    city - object
    package - object
  )
  
  (:predicates
    (at ?o1 - airplane ?o2 - airport)
    (in-city ?o1 - airport ?o2 - city)
    (at ?p - package ?pos - position)
    (in ?p - package ?t - truck)
    (at-truck ?t - truck ?pos - position)
    (connected ?pos1 - position ?pos2 - position ?c - city)
    (in-apartment ?p - package ?apt - apartment)
    (at-apartment ?apt - apartment ?pos - position)
    (empty ?t - truck)
    (same-city ?pos1 - position ?pos2 - position ?c - city)
  )
  
  (:action LOAD-TRUCK
    :parameters (?p - package ?t - truck ?pos - position)
    :precondition (and (at ?p ?pos) (at-truck ?t ?pos) (empty ?t))
    :effect (and (not (at ?p ?pos)) (not (empty ?t)) (in ?p ?t))
  )
  
  (:action LOAD-AIRPLANE
    :parameters (?p - package ?apt1 - apartment ?apt2 - apartment)
    :precondition (in-apartment ?p ?apt1))
    :effect (and (not (in-apartment ?p ?apt1)) (in-apartment ?p ?apt2))
  )
  
  (:action UNLOAD-TRUCK
    :parameters (?p - package ?t - truck ?apt - apartment)
    :precondition (and (in ?p ?t) (at-apartment ?apt ?pos) (at-truck ?t ?pos))
    :effect (and (not (in ?p ?t)) (empty ?t) (in-apartment ?p ?apt))
  )
  
  (:action UNLOAD-AIRPLANE
    :parameters (?p - package ?apt1 - apartment ?apt2 - apartment)
    :precondition (in-apartment ?p ?apt1))
    :effect (and (not (in-apartment ?p ?apt1)) (in-apartment ?p ?apt2))
  )
  
  (:action DRIVE-TRUCK
    :parameters (?t - truck ?from - position ?to - position ?c - city)
    :precondition (and (at-truck ?t ?from) (connected ?from ?to ?c))
    :effect (and (not (at-truck ?t ?from)) (at-truck ?t ?to))
  )
  
  (:action FLY-AIRPLANE
    :parameters (?apt1 - apartment ?apt2 - apartment ?apt3 - apartment)
    :precondition (and (in-apartment ?p ?apt1) (in-apartment ?p ?apt2))
    :effect (and (not (in-apartment ?p ?apt1)) (not (in-apartment ?p ?apt2)) 
             (in-apartment ?p ?apt3))
  )
)
```