(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    robot
    location
    crane
    pile
    container
  )
  (:predicates
    (adjacent ?l1 - location ?l2 - location)
    (attached ?p - pile ?l - location)
    (belong ?k - crane ?l - location)
    (in ?c - container ?p - pile)
    (on ?c1 - container ?c2 - container)
    (top ?c - container ?p - pile)
    (at ?r - robot ?l - location)
    (unloaded ?r - robot)
    (occupied ?l - location)
    (empty ?k - crane)
    (loaded ?k - crane ?c - container)
  )
  (:action take
    :parameters (?k - crane ?c - container ?p - pile ?under - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (attached ?p ?l)
      (in ?c ?p)
      (on ?c ?under)
      (top ?c ?p)
      (empty ?k)
    )
    :effect (and
      (not (empty ?k))
      (not (top ?c ?p))
      (top ?under ?p)
      (loaded ?k ?c)
      (not (in ?c ?p))
      (not (on ?c ?under))
    )
  )
  (:action put
    :parameters (?k - crane ?c - container ?p - pile ?under - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (attached ?p ?l)
      (loaded ?k ?c)
      (top ?under ?p)
      (in ?under ?p)
    )
    :effect (and
      (empty ?k)
      (not (loaded ?k ?c))
      (top ?c ?p)
      (not (top ?under ?p))
      (in ?c ?p)
      (on ?c ?under)
    )
  )
  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (belong ?k ?l)
      (at ?r ?l)
      (loaded ?k ?c)
      (unloaded ?r)
    )
    :effect (and
      (not (unloaded ?r))
      (not (loaded ?k ?c))
      (empty ?k)
    )
  )
  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (belong ?k ?l)
      (at ?r ?l)
      (empty ?k)
      (not (unloaded ?r))
    )
    :effect (and
      (unloaded ?r)
      (loaded ?k ?c)
      (not (empty ?k))
    )
  )
  (:action move
    :parameters (?r - robot ?from - location ?to - location)
    :precondition (and
      (at ?r ?from)
      (adjacent ?from ?to)
      (not (occupied ?to))
    )
    :effect (and
      (not (at ?r ?from))
      (at ?r ?to)
      (occupied ?to)
      (not (occupied ?from))
    )
  )
)