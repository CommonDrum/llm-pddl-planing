```pddl
(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    robot location crane pile container - object
  )
  (:predicates
    (adjacent ?l1 ?l2 - location)
    (attached ?p - pile ?l - location)
    (belong ?k - crane ?l - location)
    (in ?c - container ?p - pile)
    (on ?c1 ?c2 - container)
    (top ?c - container ?p - pile)
    (at ?r - robot ?l - location)
    (unloaded ?r - robot)
    (loaded ?r - robot ?c - container)
    (occupied ?l - location)
    (empty ?k - crane)
    (holding ?k - crane ?c - container)
  )
  (:action take
    :parameters (?k - crane ?c - container ?p - pile ?l - location)
    :precondition (and (belong ?k ?l) (attached ?p ?l) (in ?c ?p) (top ?c ?p) (empty ?k))
    :effect (and (not (empty ?k)) (holding ?k ?c) (not (top ?c ?p)) (not (in ?c ?p)) (when (exists (?c2 - container) (on ?c ?c2)) (top ?c2 ?p)))
  )
  (:action put
    :parameters (?k - crane ?c1 - container ?c2 - container ?p - pile ?l - location)
    :precondition (and (belong ?k ?l) (attached ?p ?l) (holding ?k ?c1) (top ?c2 ?p))
    :effect (and (empty ?k) (not (holding ?k ?c1)) (in ?c1 ?p) (on ?c1 ?c2) (top ?c1 ?p) (not (top ?c2 ?p))
  )
  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (belong ?k ?l) (at ?r ?l) (unloaded ?r) (holding ?k ?c))
    :effect (and (empty ?k) (not (holding ?k ?c)) (not (unloaded ?r)) (loaded ?r ?c))
  )
  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (belong ?k ?l) (at ?r ?l) (loaded ?r ?c) (empty ?k))
    :effect (and (holding ?k ?c) (not (loaded ?r ?c)) (unloaded ?r) (not (empty ?k)))
  )
  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (and (at ?r ?from) (adjacent ?from ?to) (not (occupied ?to)))
    :effect (and (not (at ?r ?from)) (at ?r ?to) (occupied ?to) (not (occupied ?from)))
  )
)
```