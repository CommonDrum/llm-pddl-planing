```lisp
(define (domain dwr)
  (:requirements :strips :typing)

  (:types
    location robot crane pile container - object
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
    (holding ?k - crane ?c - container)
  )

  (:action move
    :parameters (?r - robot ?from ?to - location)
    :precondition (and (at ?r ?from) (adjacent ?from ?to) (not (occupied ?to)))
    :effect (and (not (at ?r ?from)) (at ?r ?to) (not (occupied ?from)) (occupied ?to))
  )

  (:action take
    :parameters (?k - crane ?c - container ?p - pile ?l - location)
    :precondition (and (belong ?k ?l) (attached ?p ?l) (in ?c ?p) (top ?c ?p) (empty ?k))
    :effect (and (not (empty ?k)) (holding ?k ?c) (not (top ?c ?p)) (not (in ?c ?p)))
  )

  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (holding ?k ?c) (at ?r ?l) (belong ?k ?l) (unloaded ?r))
    :effect (and (empty ?k) (not (holding ?k ?c)) (not (unloaded ?r)) (in ?c ?r))
  )

  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and (in ?c ?r) (at ?r ?l) (belong ?k ?l) (empty ?k))
    :effect (and (holding ?k ?c) (not (empty ?k)) (unloaded ?r) (not (in ?c ?r)))
  )

  (:action put
    :parameters (?k - crane ?c1 ?c2 - container ?p - pile ?l - location)
    :precondition (and (holding ?k ?c1) (belong ?k ?l) (attached ?p ?l) (top ?c2 ?p))
    :effect (and (empty ?k) (not (holding ?k ?c1)) (on ?c1 ?c2) (top ?c1 ?p) (in ?c1 ?p))
  )
)
```