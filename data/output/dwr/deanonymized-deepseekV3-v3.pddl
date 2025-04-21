```pddl
(define (domain domain_name)
  (:requirements :strips :typing)
  (:types
    location - object
    pile - object
    robot - object
    crane - object
    container - object
  )
  (:predicates
    (adjacent ?x - location ?y - location)
    (attached ?x - pile ?y - location)
    (belong ?x - crane ?y - location)
    (in ?x - container ?y - pile)
    (on ?x - container ?y - container)
    (top ?x - container ?y - pile)
    (at ?x - robot ?y - location)
    (unloaded ?x - robot)
    (occupied ?x - location)
    (empty ?x - crane)
  )
  (:action move
    :parameters (?x - robot ?y - location ?z - location)
    :precondition (and (at ?x ?y) (adjacent ?y ?z))
    :effect (and (at ?x ?z) (not (at ?x ?y)))
  )
  (:action load
    :parameters (?x - crane ?y - container ?z - robot ?w - location)
    :precondition (and (empty ?x) (in ?y ?w) (at ?z ?w))
    :effect (and (belong ?x ?w) (not (empty ?x)))
  )
  (:action unload
    :parameters (?x - crane ?y - container ?z - robot ?w - location)
    :precondition (and (empty ?x) (in ?y ?w) (at ?z ?w))
    :effect (and (belong ?x ?w) (not (empty ?x)))
  (:action take
    :parameters (?x - crane ?y - container ?z - pile ?w - container ?v - location)
    :precondition (and (belong ?x ?v) (in ?y ?z) (on ?w ?y))
    :effect (and (in ?w ?z) (not (in ?y ?z)) (not (on ?w ?y)))
  )
  (:action put
    :parameters (?x - crane ?y - container ?z - pile ?w - container ?v - location)
    :precondition (and (belong ?x ?v) (in ?y ?z) (on ?w ?y))
    :effect (and (top ?w ?z) (not (in ?y ?z)) (not (on ?w ?y)))
  )
)
```