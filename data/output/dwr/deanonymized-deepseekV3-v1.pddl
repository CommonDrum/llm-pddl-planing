```pddl
(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    location - object
    pile - object
    robot - object
    crane - object
    container - object
  )
  
  (:predicates
    (adjacent ?x - pile ?y - location)
    (at ?x - container ?y - pile)
    (occupied ?x - crane ?y - location)
    (loaded ?x - location ?y - location)
    (unloaded ?x - robot)
    (empty ?x - robot ?y - location)
    (in ?x - location)
    (top ?x - container ?y - pile)
    (on ?x - container ?y - container)
    (attached ?x - crane)
  )
  
  (:action move
    :parameters (?r - robot ?from - location ?to - location)
    :precondition (and (empty ?r ?from) (loaded ?from ?to))
    :effect (and (not (empty ?r ?from)) (empty ?r ?to))
  )
  
  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (occupied ?k ?l) (empty ?r ?l) (unloaded ?r) (attached ?k))
    :effect (and (at ?c ?r))
  )
  
  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (occupied ?k ?l) (empty ?r ?l) (at ?c ?r))
    :effect (and (not (at ?c ?r)))
  )
  
  (:action take
    :parameters (?k - crane ?c1 - container ?p - pile ?c2 - container ?l - location)
    :precondition (and (occupied ?k ?l) (adjacent ?p ?l) (top ?c1 ?p) (on ?c1 ?c2))
    :effect (and (not (adjacent ?p ?l)) (adjacent ?p ?l))
  )
  
  (:action put
    :parameters (?k - crane ?c1 - container ?p - pile ?c2 - container ?l - location)
    :precondition (and (occupied ?k ?l) (adjacent ?p ?l) (top ?c1 ?p) (on ?c1 ?c2))
    :effect (and (not (adjacent ?p ?l)) (adjacent ?p ?l))
  )
)
```