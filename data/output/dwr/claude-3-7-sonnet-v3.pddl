(define (domain dwr)
  (:requirements :typing)
  (:types
    location container pile crane robot)
  
  (:predicates
    (adjacent ?l1 ?l2 - location)
    (at ?r - robot ?l - location)
    (occupied ?l - location)
    (attached ?p - pile ?l - location)
    (belong ?k - crane ?l - location)
    (holding ?k - crane ?c - container)
    (empty ?k - crane)
    (in ?c - container ?p - pile)
    (on ?c1 ?c2 - container)
    (top ?c - container ?p - pile)
    (loaded ?r - robot ?c - container)
    (unloaded ?r - robot))
  
  (:action move
    :parameters (?r - robot ?l1 ?l2 - location)
    :precondition (and
      (at ?r ?l1)
      (adjacent ?l1 ?l2))
    :effect (and
      (not (at ?r ?l1))
      (at ?r ?l2)
      (not (occupied ?l1))
      (occupied ?l2)))
  
  (:action take
    :parameters (?k - crane ?c - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (attached ?p ?l)
      (empty ?k)
      (in ?c ?p)
      (on ?c ?c2)
      (top ?c ?p))
    :effect (and
      (not (empty ?k))
      (holding ?k ?c)
      (not (in ?c ?p))
      (not (on ?c ?c2))
      (not (top ?c ?p))
      (top ?c2 ?p)))
  
  (:action put
    :parameters (?k - crane ?c - container ?p - pile ?c2 - container ?l - location)
    :precondition (and
      (belong ?k ?l)
      (attached ?p ?l)
      (holding ?k ?c)
      (top ?c2 ?p))
    :effect (and
      (empty ?k)
      (not (holding ?k ?c))
      (in ?c ?p)
      (on ?c ?c2)
      (not (top ?c2 ?p))
      (top ?c ?p)))
  
  (:action load
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (belong ?k ?l)
      (at ?r ?l)
      (holding ?k ?c)
      (unloaded ?r))
    :effect (and
      (empty ?k)
      (not (holding ?k ?c))
      (loaded ?r ?c)
      (not (unloaded ?r))))
  
  (:action unload
    :parameters (?k - crane ?c - container ?r - robot ?l - location)
    :precondition (and
      (belong ?k ?l)
      (at ?r ?l)
      (empty ?k)
      (loaded ?r ?c))
    :effect (and
      (not (empty ?k))
      (holding ?k ?c)
      (unloaded ?r)
      (not (loaded ?r ?c)))))