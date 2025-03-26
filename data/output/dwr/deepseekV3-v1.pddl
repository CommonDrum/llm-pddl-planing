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
    (occupied ?l - location)
    (empty ?k - crane)
    (loaded ?k - crane ?c - container)
  )
  (:action take
    :parameters (?k - crane ?c - container ?p - pile ?p2 - pile ?l - location)
    :precondition (and (belong ?k ?l) (attached ?p ?l) (in ?c ?p) (on ?c ?p2) (top ?c ?p) (empty ?k))
    :effect (and (not (empty ?k)) (loaded ?k ?c) (not (on ?c ?p2)) (not (top ?c ?p)) (when (not (= ?p2 pallet)) (top ?p2 ?p))
  )
  (:action put
    :parameters (?k - crane ?c - container ?p - pile ?p2 - pile ?l - location)
    :precondition (and (belong ?k ?l) (attached ?p ?l) (loaded ?k ?c) (top ?p2 ?p))
    :effect (and (empty ?k) (not (loaded ?k ?c)) (on ?c ?p2) (top ?c ?p) (not (top ?p2 ?p)))
  )
  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (belong ?k ?l) (at ?r ?l) (unloaded ?r) (loaded ?k ?c))
    :effect (and (not (unloaded ?r)) (not (loaded ?k ?c)) (empty ?k)))
  )
  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (belong ?k ?l) (at ?r ?l) (not (unloaded ?r)) (empty ?k))
    :effect (and (unloaded ?r) (loaded ?k ?c)))
  )
  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (and (at ?r ?from) (adjacent ?from ?to) (not (occupied ?to)))
    :effect (and (not (at ?r ?from)) (at ?r ?to) (occupied ?to) (not (occupied ?from))))
  )
)
```