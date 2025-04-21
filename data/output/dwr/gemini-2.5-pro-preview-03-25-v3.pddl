```pddl
(define (domain dwr)
  (:requirements :strips :typing)

  (:types
    robot location crane pile container - object
  )

  (:predicates
    (adjacent ?l1 - location ?l2 - location)
    (attached ?p - pile ?l - location)
    (belong ?k - crane ?l - location)
    (at ?r - robot ?l - location)
    (occupied ?l - location)
    (unloaded ?r - robot)
    (loaded ?r - robot ?c - container)
    (empty ?k - crane)
    (holding ?k - crane ?c - container)
    (in ?c - container ?p - pile)
    (on ?c1 - container ?c2 - container) ; c1 is on c2, c2 can be 'pallet'
    (top ?c - container ?p - pile) ; c is the top container in pile p, c can be 'pallet' if pile is empty
  )

  (:action move
    :parameters (?r - robot ?from - location ?to - location)
    :precondition (and
      (at ?r ?from)
      (adjacent ?from ?to)
      (not (occupied ?to))
    )
    :effect (and
      (at ?r ?to)
      (not (at ?r ?from))
      (occupied ?to)
      (not (occupied ?from))
    )
  )

  (:action take
    :parameters (?k - crane ?c1 - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (attached ?p ?l)
      (empty ?k)
      (in ?c1 ?p)
      (on ?c1 ?c2)
      (top ?c1 ?p)
    )
    :effect (and
      (holding ?k ?c1)
      (not (empty ?k))
      (not (in ?c1 ?p))
      (not (on ?c1 ?c2))
      (not (top ?c1 ?p))
      (top ?c2 ?p)
    )
  )

  (:action put
    :parameters (?k - crane ?c1 - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (attached ?p ?l)
      (holding ?k ?c1)
      (top ?c2 ?p)
    )
    :effect (and
      (empty ?k)
      (not (holding ?k ?c1))
      (in ?c1 ?p)
      (on ?c1 ?c2)
      (top ?c1 ?p)
      (not (top ?c2 ?p))
    )
  )

  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (belong ?k ?l)
      (at ?r ?l)
      (holding ?k ?c)
      (unloaded ?r)
    )
    :effect (and
      (empty ?k)
      (not (holding ?k ?c))
      (loaded ?r ?c)
      (not (unloaded ?r))
    )
  )

  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (belong ?k ?l)
      (at ?r ?l)
      (empty ?k)
      (loaded ?r ?c)
    )
    :effect (and
      (holding ?k ?c)
      (not (empty ?k))
      (unloaded ?r)
      (not (loaded ?r ?c))
    )
  )
)
```