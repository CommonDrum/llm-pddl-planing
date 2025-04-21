(define (domain dwr)
  (:requirements :strips :typing)
  (:types
    location robot crane container pile)

  (:predicates
    (adjacent ?l1 ?l2 - location)
    (at ?r - robot ?l - location)
    (belong ?k - crane ?l - location)
    (attached ?p - pile ?l - location)
    (in ?c - container ?p - pile)
    (on ?c1 ?c2 - container)
    (top ?c - container ?p - pile)
    (empty ?k - crane)
    (holding ?k - crane ?c - container)
    (loaded ?r - robot ?c - container)
    (unloaded ?r - robot)
    (occupied ?l - location))

  (:action move
    :parameters (?r - robot ?l1 ?l2 - location)
    :precondition (and
      (at ?r ?l1)
      (adjacent ?l1 ?l2)
      (occupied ?l1))
    :effect (and
      (not (at ?r ?l1))
      (at ?r ?l2)
      (not (occupied ?l1))
      (occupied ?l2)))

  (:action take
    :parameters (?k - crane ?c1 ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (empty ?k)
      (belong ?k ?l)
      (attached ?p ?l)
      (in ?c1 ?p)
      (top ?c1 ?p)
      (on ?c1 ?c2))
    :effect (and
      (not (empty ?k))
      (holding ?k ?c1)
      (not (top ?c1 ?p))
      (not (in ?c1 ?p))
      (not (on ?c1 ?c2))
      (top ?c2 ?p)))

  (:action put
    :parameters (?k - crane ?c1 - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (holding ?k ?c1)
      (belong ?k ?l)
      (attached ?p ?l)
      (top ?c2 ?p))
    :effect (and
      (empty ?k)
      (not (holding ?k ?c1))
      (in ?c1 ?p)
      (top ?c1 ?p)
      (on ?c1 ?c2)
      (not (top ?c2 ?p))))

  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (at ?r ?l)
      (holding ?k ?c)
      (belong ?k ?l)
      (unloaded ?r))
    :effect (and
      (not (holding ?k ?c))
      (empty ?k)
      (not (unloaded ?r))
      (loaded ?r ?c)))

  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (at ?r ?l)
      (loaded ?r ?c)
      (belong ?k ?l)
      (empty ?k))
    :effect (and
      (not (loaded ?r ?c))
      (unloaded ?r)
      (holding ?k ?c)
      (not (empty ?k)))))