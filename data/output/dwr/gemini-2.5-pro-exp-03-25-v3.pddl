```pddl
(define (domain dwr)
  (:requirements :strips :typing :conditional-effects)

  (:types
    robot location crane pile container
  )

  (:constants
    pallet - container
  )

  (:predicates
    (adjacent ?l1 - location ?l2 - location)
    (attached ?p - pile ?l - location)
    (belong ?k - crane ?l - location)
    (at ?r - robot ?l - location)
    (occupied ?l - location)
    (holding ?r - robot ?c - container)
    (unloaded ?r - robot)
    (holding ?k - crane ?c - container)
    (empty ?k - crane)
    (in ?c - container ?p - pile)
    (on ?c1 - container ?c2 - container) ; ?c2 can be another container or 'pallet'
    (top ?c - container ?p - pile)      ; ?c can be a container or 'pallet'
    (clear ?c - container)             ; ?c can be a container or 'pallet'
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
      (not (occupied ?from))
      (occupied ?to)
    )
  )

  (:action take
    :parameters (?k - crane ?c1 - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (empty ?k)
      (attached ?p ?l)
      (in ?c1 ?p)
      (on ?c1 ?c2)
      (top ?c1 ?p)
      (clear ?c1)
      (not (= ?c1 pallet)) ; Cannot take the pallet itself
    )
    :effect (and
      (not (empty ?k))
      (holding ?k ?c1)
      (not (in ?c1 ?p))
      (not (on ?c1 ?c2))
      (not (top ?c1 ?p))
      (top ?c2 ?p)
      (not (clear ?c1))
      (clear ?c2)
    )
  )

  (:action put
    :parameters (?k - crane ?c1 - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (holding ?k ?c1)
      (attached ?p ?l)
      (top ?c2 ?p)
      ; Pallet does not need to be clear to be put upon
      ; Other containers must be clear
      (or (= ?c2 pallet) (clear ?c2))
    )
    :effect (and
      (empty ?k)
      (not (holding ?k ?c1))
      (in ?c1 ?p)
      (on ?c1 ?c2)
      (not (top ?c2 ?p))
      (top ?c1 ?p)
      (clear ?c1)
      ; Only make ?c2 not clear if it's not the pallet
      (when (not (= ?c2 pallet)) (not (clear ?c2)))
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
      (not (holding ?k ?c))
      (empty ?k)
      (not (unloaded ?r))
      (holding ?r ?c)
    )
  )

  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (belong ?k ?l)
      (at ?r ?l)
      (holding ?r ?c)
      (empty ?k)
    )
    :effect (and
      (not (holding ?r ?c))
      (unloaded ?r)
      (not (empty ?k))
      (holding ?k ?c)
    )
  )
)
```